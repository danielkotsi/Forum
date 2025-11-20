INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('c1dc5ff7-d44b-4ac4-8d7f-e28730725a52','kotsi.a.daniel@gmail.com','Daniel Kotsi','','user','2025-11-14 03:07:18.240634005 +0200 EET m=+106.766808284',true);
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('7486c486-6801-454c-9140-7274950375cd','kotsi.a.daniel@gmail.com','Daniel Kotsi','','user','2025-11-14 03:08:28.564852572 +0200 EET m=+177.091026850',true);
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','kotsi.a.daniel@gmail.com','Daniel Kotsi','','user','2025-11-14 03:09:38.484375589 +0200 EET m=+10.360011463',true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','google','106551064436428351602')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','a65213e2-7624-4abf-973b-27b14453a5b6','2025-11-14 03:09:38.495799915 +0200 EET m=+10.371435808','2025-11-14 03:39:38.495799915 +0200 EET m=+1810.371435808','2025-11-14 04:09:38.495799915 +0200 EET m=+3610.371435808');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('2a06a9b8-2519-4dcb-a508-c12c04eb313d','heelo there','how you doing'd2a8168f-ca59-429f-84dc-b7b8cc11fb21'','null',1763082604, datetime(?, 'unixepoch'));
insert into post_categories (post_id,category_id) values('2a06a9b8-2519-4dcb-a508-c12c04eb313d',3);
insert into post_categories (post_id,category_id) values('2a06a9b8-2519-4dcb-a508-c12c04eb313d',2);
insert into activities(user_uuid,action,post_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','created','2a06a9b8-2519-4dcb-a508-c12c04eb313d',datetime(1763082604, 'unixepoch'));
update posts set title='heelo there',content='how you doing can i add some stuff1763082616', created_at='2a06a9b8-2519-4dcb-a508-c12c04eb313d' where id=='d2a8168f-ca59-429f-84dc-b7b8cc11fb21' and user_uuid==?
delete from post_categories where post_id=='2a06a9b8-2519-4dcb-a508-c12c04eb313d'
insert into activities(user_uuid,action,post_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','editted','2a06a9b8-2519-4dcb-a508-c12c04eb313d',datetime(1763082616, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','2a06a9b8-2519-4dcb-a508-c12c04eb313d',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','liked','2a06a9b8-2519-4dcb-a508-c12c04eb313d',datetime(1763082619, 'unixepoch'));
delete from reactions where post_id=='2a06a9b8-2519-4dcb-a508-c12c04eb313d' and user_uuid='d2a8168f-ca59-429f-84dc-b7b8cc11fb21';
delete from activities where user_uuid=='d2a8168f-ca59-429f-84dc-b7b8cc11fb21' and action=='liked' and post_id=='2a06a9b8-2519-4dcb-a508-c12c04eb313d'
insert into reactions (user_uuid,post_id,like,dislike) values ('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','2a06a9b8-2519-4dcb-a508-c12c04eb313d',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','disliked','2a06a9b8-2519-4dcb-a508-c12c04eb313d',datetime(1763082620, 'unixepoch'));
delete from reactions where post_id=='2a06a9b8-2519-4dcb-a508-c12c04eb313d' and user_uuid='d2a8168f-ca59-429f-84dc-b7b8cc11fb21';
delete from activities where user_uuid=='d2a8168f-ca59-429f-84dc-b7b8cc11fb21' and action=='disliked' and post_id=='2a06a9b8-2519-4dcb-a508-c12c04eb313d'
insert into reactions (user_uuid,post_id,like,dislike) values ('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','2a06a9b8-2519-4dcb-a508-c12c04eb313d',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','liked','2a06a9b8-2519-4dcb-a508-c12c04eb313d',datetime(1763082621, 'unixepoch'));
delete from posts where id=='2a06a9b8-2519-4dcb-a508-c12c04eb313d' and user_uuid=='d2a8168f-ca59-429f-84dc-b7b8cc11fb21'
DELETE FROM sessions WHERE cookie = 'a65213e2-7624-4abf-973b-27b14453a5b6';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','84607f42-074b-474f-9e5e-ed9bf6191964','2025-11-14 03:11:09.686783097 +0200 EET m=+101.562418970','2025-11-14 03:41:09.686783097 +0200 EET m=+1901.562418970','2025-11-14 04:11:09.686783097 +0200 EET m=+3701.562418970');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('e138067d-aacb-464d-90ca-c80cf873d2b0','hello how are you'i am good and you'd2a8168f-ca59-429f-84dc-b7b8cc11fb21'''/postimages/damo.2.jpg'',1763082759,?,?, datetime(?, 'unixepoch'));
insert into post_categories (post_id,category_id) values('e138067d-aacb-464d-90ca-c80cf873d2b0',3);
insert into post_categories (post_id,category_id) values('e138067d-aacb-464d-90ca-c80cf873d2b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','created','e138067d-aacb-464d-90ca-c80cf873d2b0',datetime(1763082759, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','e138067d-aacb-464d-90ca-c80cf873d2b0',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','disliked','e138067d-aacb-464d-90ca-c80cf873d2b0',datetime(1763082768, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('47220e6e-ea07-44d5-8cde-d1323d25c454','hello there','d2a8168f-ca59-429f-84dc-b7b8cc11fb21','e138067d-aacb-464d-90ca-c80cf873d2b0','2025-11-14 03:12:55.573803493 +0200 EET m=+207.449439386');
insert into activities(user_uuid,action,comment_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','commented','47220e6e-ea07-44d5-8cde-d1323d25c454',datetime(1763082775, 'unixepoch'));
update comments set content='hello there how are you1763082783', created_at='47220e6e-ea07-44d5-8cde-d1323d25c454' where id=='d2a8168f-ca59-429f-84dc-b7b8cc11fb21' and user_uuid==?
insert into activities(user_uuid,action,comment_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','editted','47220e6e-ea07-44d5-8cde-d1323d25c454',datetime(1763082784, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','47220e6e-ea07-44d5-8cde-d1323d25c454',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('d2a8168f-ca59-429f-84dc-b7b8cc11fb21','liked','47220e6e-ea07-44d5-8cde-d1323d25c454',datetime(1763082786, 'unixepoch'));
delete from posts where id=='e138067d-aacb-464d-90ca-c80cf873d2b0' and user_uuid=='d2a8168f-ca59-429f-84dc-b7b8cc11fb21'
DELETE FROM sessions WHERE cookie = '84607f42-074b-474f-9e5e-ed9bf6191964';
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','kotsi.a.daniel@gmail.com','danikots','$2a$10$Nd3YyVorJ2JeK7FgTekNZOXY4NLTQIWBQKXXQ9h3pzDIo9XIs7232','user','2025-11-14 03:44:06.753069487 +0200 EET m=+458.655199334',false);
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','4b5b3ca6-f357-4890-a3b6-4a54347dc5d9','2025-11-14 03:44:42.035240515 +0200 EET m=+493.937370352','2025-11-14 04:14:42.035240515 +0200 EET m=+2293.937370352','2025-11-14 04:44:42.035240515 +0200 EET m=+4093.937370352');
DELETE FROM sessions WHERE cookie = '4b5b3ca6-f357-4890-a3b6-4a54347dc5d9';
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('0671021d-9dfa-45de-a125-6b623846348b','kotsi.a.daniel@gmail.com','Daniel Kotsi','','user','2025-11-14 03:44:47.284530508 +0200 EET m=+499.186660345',true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('0671021d-9dfa-45de-a125-6b623846348b','google','106551064436428351602')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('0671021d-9dfa-45de-a125-6b623846348b','84d24368-992f-44d3-8899-a7c433a737c1','2025-11-14 03:44:47.298989844 +0200 EET m=+499.201119681','2025-11-14 04:14:47.298989844 +0200 EET m=+2299.201119681','2025-11-14 04:44:47.298989844 +0200 EET m=+4099.201119681');
DELETE FROM sessions WHERE cookie = '84d24368-992f-44d3-8899-a7c433a737c1';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','8013b906-ccc5-4499-864f-505830e461c6','2025-11-14 03:56:12.116312724 +0200 EET m=+1184.018442561','2025-11-14 04:26:12.116312724 +0200 EET m=+2984.018442561','2025-11-14 04:56:12.116312724 +0200 EET m=+4784.018442561');
DELETE FROM sessions WHERE cookie = '8013b906-ccc5-4499-864f-505830e461c6';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','20097282-be26-4986-b871-4b78b30eff20','2025-11-14 04:20:21.38437688 +0200 EET m=+24.650464097','2025-11-14 04:50:21.38437688 +0200 EET m=+1824.650464097','2025-11-14 04:56:12.116312724 +0200 +0200');
DELETE FROM sessions WHERE cookie = '20097282-be26-4986-b871-4b78b30eff20';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','22c2cc5a-ed13-460e-a186-5a2e11006ae6','2025-11-14 04:35:40.990686137 +0200 EET m=+240.705153183','2025-11-14 05:05:40.990686137 +0200 EET m=+2040.705153183','2025-11-14 04:56:12.116312724 +0200 +0200');
DELETE FROM sessions WHERE cookie = '22c2cc5a-ed13-460e-a186-5a2e11006ae6';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','ddf8f29a-2ca2-4fe1-a5b2-23c48a537747','2025-11-14 14:52:49.796154112 +0000 UTC m=+110.020582468','2025-11-14 15:22:49.796154112 +0000 UTC m=+1910.020582468','2025-11-14 15:52:49.796154112 +0000 UTC m=+3710.020582468');
DELETE FROM sessions WHERE cookie = 'ddf8f29a-2ca2-4fe1-a5b2-23c48a537747';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','eb04f89c-89b1-4c34-bcf1-fcb5648c5d08','2025-11-14 14:54:26.264979655 +0000 UTC m=+206.489408007','2025-11-14 15:24:26.264979655 +0000 UTC m=+2006.489408007','2025-11-14 15:54:26.264979655 +0000 UTC m=+3806.489408007');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('50f52de8-2bd5-4568-b630-9fc6495daedc','hello there','how are you'd99d5c64-2552-4af8-affa-6ca2f146e539'
','null',1763132355, datetime(?, 'unixepoch'));
insert into post_categories (post_id,category_id) values('50f52de8-2bd5-4568-b630-9fc6495daedc',4);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763132355, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('d99d5c64-2552-4af8-affa-6ca2f146e539','50f52de8-2bd5-4568-b630-9fc6495daedc',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','disliked','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763132357, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('24530c02-0178-41db-a5ef-7bfae0c1de34','hello there my friend','d99d5c64-2552-4af8-affa-6ca2f146e539','50f52de8-2bd5-4568-b630-9fc6495daedc','2025-11-14 14:59:30.608245805 +0000 UTC m=+510.832674158');
insert into activities(user_uuid,action,comment_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','commented','24530c02-0178-41db-a5ef-7bfae0c1de34',datetime(1763132370, 'unixepoch'));
update comments set content='lets edit everything', created_at=1763132390 where id=='24530c02-0178-41db-a5ef-7bfae0c1de34' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
insert into activities(user_uuid,action,comment_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','24530c02-0178-41db-a5ef-7bfae0c1de34',datetime(1763132390, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'eb04f89c-89b1-4c34-bcf1-fcb5648c5d08';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','035b98c6-521c-49b6-ae3e-228cecac918e','2025-11-14 15:00:48.789481185 +0000 UTC m=+589.013909535','2025-11-14 15:30:48.789481185 +0000 UTC m=+2389.013909535','2025-11-14 16:00:48.789481185 +0000 UTC m=+4189.013909535');
DELETE FROM sessions WHERE cookie = '035b98c6-521c-49b6-ae3e-228cecac918e';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','fbb02a6e-a936-4af3-a306-c959d1c00095','2025-11-14 16:43:58.397116039 +0000 UTC m=+6091.090027299','2025-11-14 17:13:58.397116039 +0000 UTC m=+7891.090027299','2025-11-14 17:43:58.397116039 +0000 UTC m=+9691.090027299');
DELETE FROM sessions WHERE cookie = 'fbb02a6e-a936-4af3-a306-c959d1c00095';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','66f81b78-e0af-431e-bda1-8593dbeb0da1','2025-11-14 16:59:00.106355794 +0000 UTC m=+6992.799267049','2025-11-14 17:29:00.106355794 +0000 UTC m=+8792.799267049','2025-11-14 17:43:58.397116039 +0000 UTC');
update posts set title='hello there',content='how are you1763139937
', created_at='50f52de8-2bd5-4568-b630-9fc6495daedc' where id=='d99d5c64-2552-4af8-affa-6ca2f146e539' and user_uuid==?
delete from post_categories where post_id=='50f52de8-2bd5-4568-b630-9fc6495daedc'
insert into post_categories (post_id,category_id) values('50f52de8-2bd5-4568-b630-9fc6495daedc',3);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763139937, 'unixepoch'));
update posts set title='hello there',content='how are you1763139974
', created_at='50f52de8-2bd5-4568-b630-9fc6495daedc' where id=='d99d5c64-2552-4af8-affa-6ca2f146e539' and user_uuid==?
delete from post_categories where post_id=='50f52de8-2bd5-4568-b630-9fc6495daedc'
insert into post_categories (post_id,category_id) values('50f52de8-2bd5-4568-b630-9fc6495daedc',3);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763139974, 'unixepoch'));
update posts set title='hello there',content='how are you1763140166
', created_at='50f52de8-2bd5-4568-b630-9fc6495daedc' where id=='d99d5c64-2552-4af8-affa-6ca2f146e539' and user_uuid==?
delete from post_categories where post_id=='50f52de8-2bd5-4568-b630-9fc6495daedc'
insert into post_categories (post_id,category_id) values('50f52de8-2bd5-4568-b630-9fc6495daedc',4);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763140166, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('6cf0bd82-e89c-4548-b264-00d65ba6d4b0','qwrgyt','arhg','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/mario.jpg', datetime(1763140324, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763140324, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '66f81b78-e0af-431e-bda1-8593dbeb0da1';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','914d36c8-846b-47a0-9478-ca7667c707e6','2025-11-14 17:18:18.592230749 +0000 UTC m=+8151.285142004','2025-11-14 17:48:18.592230749 +0000 UTC m=+9951.285142004','2025-11-14 17:43:58.397116039 +0000 UTC');
insert into reactions (user_uuid,post_id,like,dislike) values ('d99d5c64-2552-4af8-affa-6ca2f146e539','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','liked','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763140727, 'unixepoch'));
delete from reactions where post_id=='50f52de8-2bd5-4568-b630-9fc6495daedc' and user_uuid='d99d5c64-2552-4af8-affa-6ca2f146e539';
delete from activities where user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539' and action=='disliked' and post_id=='50f52de8-2bd5-4568-b630-9fc6495daedc'
insert into reactions (user_uuid,post_id,like,dislike) values ('d99d5c64-2552-4af8-affa-6ca2f146e539','50f52de8-2bd5-4568-b630-9fc6495daedc',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','liked','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763140741, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('3fca4642-2845-4ba0-a362-f66a507a6163','hello stamati','d99d5c64-2552-4af8-affa-6ca2f146e539','50f52de8-2bd5-4568-b630-9fc6495daedc','2025-11-14 17:19:14.970918951 +0000 UTC m=+8207.663830207');
insert into activities(user_uuid,action,comment_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','commented','3fca4642-2845-4ba0-a362-f66a507a6163',datetime(1763140754, 'unixepoch'));
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('3a902d85-ae4f-46a7-a2f0-3dea88b38613','kotsi.a.daniel@gmail.com','danikots','$2a$10$jouujXGAjyT1O.gL6UE7n.Dh1hKswcICQgK6IVgxeNbTXk06jFUCO','user','2025-11-20 18:24:24.441887671 +0000 UTC m=+119.445232530',false);
DELETE FROM users WHERE uuid = '3a902d85-ae4f-46a7-a2f0-3dea88b38613';
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','kotsi.a.daniel@gmail.com','danikots','$2a$10$ZapDMIfoFvCJqYyI/0RxY.gPfokbkDo3X8.SqJCRseLJ8S.jghWxa','user','2025-11-20 18:29:56.12555244 +0000 UTC m=+451.128897301',false);
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','0bce991c-cf36-4850-89c2-f2f873f146eb','2025-11-20 18:32:00.060360506 +0000 UTC m=+575.063705362','2025-11-20 19:02:00.060360506 +0000 UTC m=+2375.063705362','2025-11-20 19:32:00.060360506 +0000 UTC m=+4175.063705362');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('cbc67d0f-2f58-48eb-9c18-fcfe92039e73','helloo there','how are you'cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
','null',1763663532, datetime(?, 'unixepoch'));
insert into post_categories (post_id,category_id) values('cbc67d0f-2f58-48eb-9c18-fcfe92039e73',4);
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','created','cbc67d0f-2f58-48eb-9c18-fcfe92039e73',datetime(1763663532, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc','this is mario','its me mario','cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','/postimages/95066f1d-1fd5-4d1b-a08c-fcf81a9583a4.png', datetime(1763663657, 'unixepoch'));
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',3);
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','created','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',datetime(1763663657, 'unixepoch'));
update posts set title='this is mario',content='its me mario',image='null', created_at=1763663667 where id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
delete from post_categories where post_id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc'
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','editted','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',datetime(1763663667, 'unixepoch'));
update posts set title='this is mario',content='its me mario', created_at=1763663730 where id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
delete from post_categories where post_id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc'
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',4);
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','editted','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',datetime(1763663730, 'unixepoch'));
update posts set title='this is mario',content='its me mario', created_at=1763664275 where id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
delete from post_categories where post_id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc'
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',4);
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','editted','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',datetime(1763664275, 'unixepoch'));
update posts set title='this is mario',content='its me mario', created_at=1763664279 where id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
delete from post_categories where post_id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc'
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',4);
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',3);
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','editted','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',datetime(1763664279, 'unixepoch'));
update posts set title='this is mario',content='its me mario', created_at=1763664285 where id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
delete from post_categories where post_id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc'
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',4);
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',3);
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',2);
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','editted','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',datetime(1763664285, 'unixepoch'));
update posts set title='this is mario',content='its me mario', created_at=1763664288 where id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
delete from post_categories where post_id=='7b1e8d5d-9166-4fc1-8179-4cf94f877dfc'
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',4);
insert into post_categories (post_id,category_id) values('7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',2);
insert into activities(user_uuid,action,post_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','editted','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc',datetime(1763664288, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('30bfd594-ed4f-4220-9345-015d8492a7e5','hello there','cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc','2025-11-20 18:44:56.535137823 +0000 UTC m=+1351.538482680');
insert into activities(user_uuid,action,comment_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','commented','30bfd594-ed4f-4220-9345-015d8492a7e5',datetime(1763664296, 'unixepoch'));
delete from comments where id=='30bfd594-ed4f-4220-9345-015d8492a7e5' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
insert into comments(id,content,user_uuid,post_id,created_at) values('60657860-cd37-4fbe-aa47-c70ea910bf7b','anothwer comment','cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','7b1e8d5d-9166-4fc1-8179-4cf94f877dfc','2025-11-20 18:45:03.581633269 +0000 UTC m=+1358.584978126');
insert into activities(user_uuid,action,comment_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','commented','60657860-cd37-4fbe-aa47-c70ea910bf7b',datetime(1763664303, 'unixepoch'));
update comments set content='anothwer comlets change the comment', created_at=1763664315 where id=='60657860-cd37-4fbe-aa47-c70ea910bf7b' and user_uuid=='cca93c48-bdd1-424c-ba7c-a7c9e6aaa782'
insert into activities(user_uuid,action,comment_id,created_at) values('cca93c48-bdd1-424c-ba7c-a7c9e6aaa782','editted','60657860-cd37-4fbe-aa47-c70ea910bf7b',datetime(1763664315, 'unixepoch'));
