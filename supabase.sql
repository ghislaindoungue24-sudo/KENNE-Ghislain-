-- AVANT D'EXÉCUTER : remplacez VOTRE_EMAIL (une seule fois, ci-dessous) par l'e-mail du propriétaire, en minuscules.
create function is_owner() returns boolean language sql stable as $$ select coalesce(auth.jwt()->>'email','')='VOTRE_EMAIL' $$;
create table products(id bigint generated always as identity primary key,name text not null,price numeric not null default 0,stock int not null default 0 check(stock>=0),description text default '',photo text default '');
create table orders(id bigint generated always as identity primary key,created_at timestamptz default now(),product_ids bigint[],items text,customer text,city text,payment text,cancelled boolean default false);
create table views(product_id bigint primary key references products on delete cascade,n int not null default 0);
alter table products enable row level security;alter table orders enable row level security;alter table views enable row level security;
create policy lire on products for select using(true);
create policy gerer on products for all using(is_owner()) with check(is_owner());
create policy commandes on orders for select using(is_owner());
create policy clics on views for select using(is_owner());
create function place_order(ids bigint[],customer text,city text,payment text) returns void language plpgsql security definer set search_path=public as $$
declare i bigint; n text; liste text[]:='{}';
begin
 if coalesce(array_length(ids,1),0) not between 1 and 5 then raise exception 'quantite'; end if;
 foreach i in array ids loop
  update products set stock=stock-1 where id=i and stock>0 returning name into n;
  if not found then raise exception 'rupture'; end if;
  liste:=liste||n;
 end loop;
 insert into orders(product_ids,items,customer,city,payment) values(ids,array_to_string(liste,', '),left(customer,80),left(city,80),left(payment,40));
end $$;
create function cancel_order(oid bigint) returns void language plpgsql security definer set search_path=public as $$
declare i bigint; l bigint[];
begin
 if not is_owner() then raise exception 'interdit'; end if;
 update orders set cancelled=true where id=oid and not cancelled returning product_ids into l;
 foreach i in array coalesce(l,'{}') loop update products set stock=stock+1 where id=i; end loop;
end $$;
create function add_view(pid bigint) returns void language sql security definer set search_path=public as $$
 insert into views values(pid,1) on conflict(product_id) do update set n=views.n+1 $$;
insert into storage.buckets(id,name,public) values('photos','photos',true);
create policy photos_owner on storage.objects for insert with check(bucket_id='photos' and is_owner());
alter publication supabase_realtime add table products;
