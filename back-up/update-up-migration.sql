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
DELETE FROM sessions WHERE cookie = '914d36c8-846b-47a0-9478-ca7667c707e6';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','45039d9f-edc7-4cda-93fc-7ced35b727f1','2025-11-16 13:51:10.44533707 +0000 UTC m=+16.265718870','2025-11-16 14:21:10.44533707 +0000 UTC m=+1816.265718870','2025-11-16 14:51:10.44533707 +0000 UTC m=+3616.265718870');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('c83fface-d4fb-4082-aa1a-a2d9ce6ba40e','hello there how are you','this is a post to edit the categories of it','d99d5c64-2552-4af8-affa-6ca2f146e539','null', datetime(1763301100, 'unixepoch'));
insert into post_categories (post_id,category_id) values('c83fface-d4fb-4082-aa1a-a2d9ce6ba40e',3);
insert into post_categories (post_id,category_id) values('c83fface-d4fb-4082-aa1a-a2d9ce6ba40e',2);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','c83fface-d4fb-4082-aa1a-a2d9ce6ba40e',datetime(1763301100, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '45039d9f-edc7-4cda-93fc-7ced35b727f1';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','150fb091-574e-4a13-a084-17cd4b18f0bc','2025-11-16 14:13:56.154983863 +0000 UTC m=+1381.975365663','2025-11-16 14:43:56.154983863 +0000 UTC m=+3181.975365663','2025-11-16 14:51:10.44533707 +0000 UTC');
update posts set title='hello there',content='how are you1763302451
', created_at='50f52de8-2bd5-4568-b630-9fc6495daedc' where id=='d99d5c64-2552-4af8-affa-6ca2f146e539' and user_uuid==?
delete from post_categories where post_id=='50f52de8-2bd5-4568-b630-9fc6495daedc'
insert into post_categories (post_id,category_id) values('50f52de8-2bd5-4568-b630-9fc6495daedc',4);
insert into post_categories (post_id,category_id) values('50f52de8-2bd5-4568-b630-9fc6495daedc',3);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763302451, 'unixepoch'));
update posts set title='hello there',content='how are you1763302456
', created_at='50f52de8-2bd5-4568-b630-9fc6495daedc' where id=='d99d5c64-2552-4af8-affa-6ca2f146e539' and user_uuid==?
delete from post_categories where post_id=='50f52de8-2bd5-4568-b630-9fc6495daedc'
insert into post_categories (post_id,category_id) values('50f52de8-2bd5-4568-b630-9fc6495daedc',3);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','50f52de8-2bd5-4568-b630-9fc6495daedc',datetime(1763302456, 'unixepoch'));
update posts set title='qwrgyt',content='arhg', created_at=1763302655 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',3);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763302655, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763302684 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',3);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763302684, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763302690 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763302690, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('d99d5c64-2552-4af8-affa-6ca2f146e539','c83fface-d4fb-4082-aa1a-a2d9ce6ba40e',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','liked','c83fface-d4fb-4082-aa1a-a2d9ce6ba40e',datetime(1763302873, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('f8ce8397-608c-4fb8-ab41-e512253bd08f','hello there super marion','d99d5c64-2552-4af8-affa-6ca2f146e539','6cf0bd82-e89c-4548-b264-00d65ba6d4b0','2025-11-16 14:21:31.379344163 +0000 UTC m=+1837.199725961');
insert into activities(user_uuid,action,comment_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','commented','f8ce8397-608c-4fb8-ab41-e512253bd08f',datetime(1763302891, 'unixepoch'));
update comments set content='hello there super marion.. oops soryy it is mario', created_at=1763302904 where id=='f8ce8397-608c-4fb8-ab41-e512253bd08f' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
insert into activities(user_uuid,action,comment_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','f8ce8397-608c-4fb8-ab41-e512253bd08f',datetime(1763302905, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763303066 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763303066, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('ab27d49b-803d-48a9-a64b-046fa5252208','another post','this is another post with image or not','d99d5c64-2552-4af8-affa-6ca2f146e539','null', datetime(1763303130, 'unixepoch'));
insert into post_categories (post_id,category_id) values('ab27d49b-803d-48a9-a64b-046fa5252208',3);
insert into post_categories (post_id,category_id) values('ab27d49b-803d-48a9-a64b-046fa5252208',2);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','ab27d49b-803d-48a9-a64b-046fa5252208',datetime(1763303130, 'unixepoch'));
update posts set title='hello there how are you',content='this is a post to edit the categor lets xhange rthat a little bit', created_at=1763303145 where id=='c83fface-d4fb-4082-aa1a-a2d9ce6ba40e' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='c83fface-d4fb-4082-aa1a-a2d9ce6ba40e'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','c83fface-d4fb-4082-aa1a-a2d9ce6ba40e',datetime(1763303145, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('d99d5c64-2552-4af8-affa-6ca2f146e539','ab27d49b-803d-48a9-a64b-046fa5252208',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','liked','ab27d49b-803d-48a9-a64b-046fa5252208',datetime(1763303168, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '150fb091-574e-4a13-a084-17cd4b18f0bc';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','94fab7a9-c118-416f-a852-128c799b75d3','2025-11-16 14:33:25.028936405 +0000 UTC m=+2550.849318209','2025-11-16 15:03:25.028936405 +0000 UTC m=+4350.849318209','2025-11-16 14:51:10.44533707 +0000 UTC');
DELETE FROM sessions WHERE cookie = '94fab7a9-c118-416f-a852-128c799b75d3';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','fc53edd9-3e35-4369-ba04-d41513770982','2025-11-16 14:48:37.109881072 +0000 UTC m=+3462.930262874','2025-11-16 15:18:37.109881072 +0000 UTC m=+5262.930262874','2025-11-16 14:51:10.44533707 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'fc53edd9-3e35-4369-ba04-d41513770982';
DELETE FROM sessions WHERE cookie = 'fc53edd9-3e35-4369-ba04-d41513770982';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','5a820da6-e727-4c52-80b5-cf7703fb51bc','2025-11-16 14:57:16.317063427 +0000 UTC m=+3982.137445226','2025-11-16 15:27:16.317063427 +0000 UTC m=+5782.137445226','2025-11-16 15:57:16.317063427 +0000 UTC m=+7582.137445226');
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763305201 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305201, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763305213 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305213, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763305218 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305218, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763305226 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305226, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763305234 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305234, 'unixepoch'));
update posts set title='qwrgyt',content='this is super mario and i am changing the categories of him', created_at=1763305242 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305242, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('61975996-94c2-4b12-947c-8819716c86a0','helo there ','how arte uou'd99d5c64-2552-4af8-affa-6ca2f146e539'','null',1763305274, datetime(?, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','61975996-94c2-4b12-947c-8819716c86a0',datetime(1763305274, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305495 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305495, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305548 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305548, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305671 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305671, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305678 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305678, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305746 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305746, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305866 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305866, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305877 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305877, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '5a820da6-e727-4c52-80b5-cf7703fb51bc';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','a12631dc-38d0-48bb-9c30-563c73d46bb5','2025-11-16 15:12:56.84195456 +0000 UTC m=+117.623265972','2025-11-16 15:42:56.84195456 +0000 UTC m=+1917.623265972','2025-11-16 15:57:16.317063427 +0000 UTC');
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763305983 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763305983, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763306017 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763306017, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763306079 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763306079, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763306180 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763306180, 'unixepoch'));
update posts set title='Super MARIO',content='this is super mario and i am changing the categories of him', created_at=1763306240 where id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6cf0bd82-e89c-4548-b264-00d65ba6d4b0'
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',4);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',2);
insert into post_categories (post_id,category_id) values('6cf0bd82-e89c-4548-b264-00d65ba6d4b0',1);
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6cf0bd82-e89c-4548-b264-00d65ba6d4b0',datetime(1763306240, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('34174870-c986-4f5d-9fae-e15c17bef7bf','herli','this is a post with an image','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/earth.png', datetime(1763306411, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306411, 'unixepoch'));
update posts set title='herli',content='this is a post with an image', created_at=1763306416 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306416, 'unixepoch'));
update posts set title='herli',content='this is a post with an image', created_at=1763306574 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306574, 'unixepoch'));
update posts set title='herli',content='this is a post with an image', created_at=1763306623 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306623, 'unixepoch'));
update posts set title='herli',content='this is a post with an image', created_at=1763306671 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306671, 'unixepoch'));
update posts set title='herli',content='this is a post with an image',image='null', created_at=1763306740 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306740, 'unixepoch'));
update posts set title='herli',content='this is a post with an image',image='/postimages/earth.png', created_at=1763306753 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306754, 'unixepoch'));
update posts set title='herli',content='this is a post with an image', created_at=1763306758 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306758, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'a12631dc-38d0-48bb-9c30-563c73d46bb5';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','d4facc4f-b863-47b6-a647-25ad6919551c','2025-11-16 15:28:07.533929742 +0000 UTC m=+151.975553343','2025-11-16 15:58:07.533929742 +0000 UTC m=+1951.975553343','2025-11-16 15:57:16.317063427 +0000 UTC');
update posts set title='herli',content='this is a post with an image',image='null', created_at=1763306894 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306894, 'unixepoch'));
update posts set title='herli',content='this is a post with an image',image='/postimages/earth.png', created_at=1763306901 where id=='34174870-c986-4f5d-9fae-e15c17bef7bf' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='34174870-c986-4f5d-9fae-e15c17bef7bf'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','34174870-c986-4f5d-9fae-e15c17bef7bf',datetime(1763306901, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'd4facc4f-b863-47b6-a647-25ad6919551c';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','f6ee5236-2749-493a-930b-3fe622924d12','2025-11-16 15:49:59.855175617 +0000 UTC m=+5.315188371','2025-11-16 16:19:59.855175617 +0000 UTC m=+1805.315188371','2025-11-16 15:57:16.317063427 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'd4facc4f-b863-47b6-a647-25ad6919551c';
DELETE FROM sessions WHERE cookie = 'f6ee5236-2749-493a-930b-3fe622924d12';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','dfe2e941-0145-40b2-be31-521f595c4673','2025-11-16 15:53:02.222302284 +0000 UTC m=+187.682315033','2025-11-16 16:23:02.222302284 +0000 UTC m=+1987.682315033','2025-11-16 16:53:02.222302284 +0000 UTC m=+3787.682315033');
DELETE FROM sessions WHERE cookie = 'dfe2e941-0145-40b2-be31-521f595c4673';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','353b9094-d7a3-4505-aa0a-899813b5f73d','2025-11-16 15:53:53.532653966 +0000 UTC m=+12.623736150','2025-11-16 16:23:53.532653966 +0000 UTC m=+1812.623736150','2025-11-16 16:53:53.532653966 +0000 UTC m=+3612.623736150');
DELETE FROM sessions WHERE cookie = '353b9094-d7a3-4505-aa0a-899813b5f73d';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','c45874b7-de79-4e0b-aaf8-ecf4fbf1a7bd','2025-11-16 15:54:13.534692292 +0000 UTC m=+32.625774476','2025-11-16 16:24:13.534692292 +0000 UTC m=+1832.625774476','2025-11-16 16:54:13.534692292 +0000 UTC m=+3632.625774476');
DELETE FROM sessions WHERE cookie = 'c45874b7-de79-4e0b-aaf8-ecf4fbf1a7bd';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','3bc16822-0597-43f6-a03e-ea2b90d74e6e','2025-11-16 15:54:40.814893623 +0000 UTC m=+59.905975807','2025-11-16 16:24:40.814893623 +0000 UTC m=+1859.905975807','2025-11-16 16:54:40.814893623 +0000 UTC m=+3659.905975807');
DELETE FROM sessions WHERE cookie = '3bc16822-0597-43f6-a03e-ea2b90d74e6e';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','b7fb3aeb-fb03-4075-871a-161bfdefff25','2025-11-16 16:07:10.358259808 +0000 UTC m=+809.449341999','2025-11-16 16:37:10.358259808 +0000 UTC m=+2609.449341999','2025-11-16 17:07:10.358259808 +0000 UTC m=+4409.449341999');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('33bb7fd6-8531-46e6-bc0e-750ca595bba6','gswertyh','this is a post to check the duplicate from images in the server','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/earth.png', datetime(1763309257, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','33bb7fd6-8531-46e6-bc0e-750ca595bba6',datetime(1763309257, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('53f09aa6-f89d-4fda-9041-a2077a9ac1f9','hello ','i want to check the dupliccates','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/earth.png', datetime(1763309617, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','53f09aa6-f89d-4fda-9041-a2077a9ac1f9',datetime(1763309617, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('70ef0a8f-48ba-47b2-a0e9-0eefca806159','adth','aeryh','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/9b1638b6-b158-4d6c-82b1-d9aece298308', datetime(1763309952, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','70ef0a8f-48ba-47b2-a0e9-0eefca806159',datetime(1763309952, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'b7fb3aeb-fb03-4075-871a-161bfdefff25';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','ec464ddf-50ec-4964-9c5c-8b95d46ba04a','2025-11-16 16:27:26.155406636 +0000 UTC m=+2025.246488819','2025-11-16 16:57:26.155406636 +0000 UTC m=+3825.246488819','2025-11-16 17:27:26.155406636 +0000 UTC m=+5625.246488819');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('3b6550f2-9512-4b86-9900-209feeddfc1e','sdht','sdthsdth','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/254fb9db-3635-494d-bd50-e73670c1d12bpng', datetime(1763310456, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','3b6550f2-9512-4b86-9900-209feeddfc1e',datetime(1763310456, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('59848629-4532-4e5c-9d5a-9ea7fc46eee8','sdfrh','aderhqwe5','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/93e64926-dcd0-4ebc-911b-522c9c427eaa.png', datetime(1763310533, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','59848629-4532-4e5c-9d5a-9ea7fc46eee8',datetime(1763310533, 'unixepoch'));
update posts set title='sdfrh',content='aderhqwe5',image='null', created_at=1763310613 where id=='59848629-4532-4e5c-9d5a-9ea7fc46eee8' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='59848629-4532-4e5c-9d5a-9ea7fc46eee8'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','59848629-4532-4e5c-9d5a-9ea7fc46eee8',datetime(1763310613, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('948680f6-bea1-4b75-be72-35ee3353b186','asdrh','adth','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/8b5751cc-6936-4594-b2c2-72ab2c0820ac.png', datetime(1763310712, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','948680f6-bea1-4b75-be72-35ee3353b186',datetime(1763310712, 'unixepoch'));
update posts set title='asdrh',content='adth',image='null', created_at=1763310721 where id=='948680f6-bea1-4b75-be72-35ee3353b186' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='948680f6-bea1-4b75-be72-35ee3353b186'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','948680f6-bea1-4b75-be72-35ee3353b186',datetime(1763310721, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('48baf2c0-496c-4303-bf25-ffbb73f40ca2','asetju','aerdjhu','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/45d36fa3-302c-4008-ae4d-002dfa115cfb.png', datetime(1763310810, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','48baf2c0-496c-4303-bf25-ffbb73f40ca2',datetime(1763310810, 'unixepoch'));
delete from posts where id=='48baf2c0-496c-4303-bf25-ffbb73f40ca2' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('51816cb7-96c7-468e-9529-0a81dc16812b','sdgnjht','aegtjhasdgfj','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/94a4b2f3-0631-4a71-8765-155f317007ca.png', datetime(1763310830, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','51816cb7-96c7-468e-9529-0a81dc16812b',datetime(1763310830, 'unixepoch'));
update posts set title='sdgnjht',content='aegtjhasdgfj',image='null', created_at=1763310835 where id=='51816cb7-96c7-468e-9529-0a81dc16812b' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='51816cb7-96c7-468e-9529-0a81dc16812b'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','51816cb7-96c7-468e-9529-0a81dc16812b',datetime(1763310835, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('309f017e-7fed-4bf5-9565-df100710b2d4','aerhywert','srytjsdfgh','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/922d7c83-eeca-479e-84e0-ee6a14d6a64a.png', datetime(1763310929, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','309f017e-7fed-4bf5-9565-df100710b2d4',datetime(1763310929, 'unixepoch'));
update posts set title='aerhywert',content='srytjsdfgh',image='null', created_at=1763310940 where id=='309f017e-7fed-4bf5-9565-df100710b2d4' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='309f017e-7fed-4bf5-9565-df100710b2d4'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','309f017e-7fed-4bf5-9565-df100710b2d4',datetime(1763310940, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('4b6a4a11-ce3f-4c02-9f9e-9f6edf8b8e56','sdh','adh','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/056aa429-dd80-4626-b71a-f95d1eaf425c.png', datetime(1763310975, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','4b6a4a11-ce3f-4c02-9f9e-9f6edf8b8e56',datetime(1763310975, 'unixepoch'));
update posts set title='sdh',content='adh',image='null', created_at=1763310989 where id=='4b6a4a11-ce3f-4c02-9f9e-9f6edf8b8e56' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='4b6a4a11-ce3f-4c02-9f9e-9f6edf8b8e56'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','4b6a4a11-ce3f-4c02-9f9e-9f6edf8b8e56',datetime(1763310989, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('b11da33c-905d-4ecd-8e03-4b2b935c1d73','bsdfbytj','sdgvb zxfh','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/4eb78b8b-f986-4ad7-8516-a934a3d87ed5.png', datetime(1763311080, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','b11da33c-905d-4ecd-8e03-4b2b935c1d73',datetime(1763311080, 'unixepoch'));
update posts set title='bsdfbytj',content='sdgvb zxfh',image='null', created_at=1763311090 where id=='b11da33c-905d-4ecd-8e03-4b2b935c1d73' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='b11da33c-905d-4ecd-8e03-4b2b935c1d73'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','b11da33c-905d-4ecd-8e03-4b2b935c1d73',datetime(1763311090, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('8df1f70d-4f9e-4d48-be0e-2f51fb192623','sdgtj','sdgtjsdg','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/867b74d1-5fc3-420b-b947-fd33cb61048a.png', datetime(1763311166, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','8df1f70d-4f9e-4d48-be0e-2f51fb192623',datetime(1763311166, 'unixepoch'));
update posts set title='sdgtj',content='sdgtjsdg',image='null', created_at=1763311225 where id=='8df1f70d-4f9e-4d48-be0e-2f51fb192623' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='8df1f70d-4f9e-4d48-be0e-2f51fb192623'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','8df1f70d-4f9e-4d48-be0e-2f51fb192623',datetime(1763311225, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('85e30b9f-97d8-4ddd-afdc-465f5d418542','sdthwetjh','sjhwrth','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/126ba755-5878-41a2-90f0-c3e040e9f8ac.png', datetime(1763311252, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','85e30b9f-97d8-4ddd-afdc-465f5d418542',datetime(1763311252, 'unixepoch'));
update posts set title='sdthwetjh',content='sjhwrth',image='null', created_at=1763311259 where id=='85e30b9f-97d8-4ddd-afdc-465f5d418542' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='85e30b9f-97d8-4ddd-afdc-465f5d418542'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','85e30b9f-97d8-4ddd-afdc-465f5d418542',datetime(1763311259, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('77100709-ff84-48cd-8e77-ae31fa875094','sdth','sdhfset','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/f8c81be7-cf43-4c79-bf5e-28332ff2f690.png', datetime(1763311317, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','77100709-ff84-48cd-8e77-ae31fa875094',datetime(1763311317, 'unixepoch'));
delete from posts where id=='77100709-ff84-48cd-8e77-ae31fa875094' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
DELETE FROM sessions WHERE cookie = 'ec464ddf-50ec-4964-9c5c-8b95d46ba04a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('d99d5c64-2552-4af8-affa-6ca2f146e539','00bbba4b-2628-4692-900c-f3fc99a7b0fd','2025-11-16 16:44:00.089337165 +0000 UTC m=+30.774348847','2025-11-16 17:14:00.089337165 +0000 UTC m=+1830.774348847','2025-11-16 17:44:00.089337165 +0000 UTC m=+3630.774348847');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('68fff609-51b1-4728-a843-3e151b91ce48','asfhweth','sdasegrthfb','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/759e85dd-95fd-4a08-b69e-df1df73e9f97.png', datetime(1763311450, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','68fff609-51b1-4728-a843-3e151b91ce48',datetime(1763311450, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('351ff76e-9e3b-42ec-a0e5-6394f1eb3d8b','hello this is a poost to be removed to check whether the image isremoved as well','this is the post','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/e5d09c61-e4a6-41e3-9128-70f6b9a18eda.png', datetime(1763311502, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','351ff76e-9e3b-42ec-a0e5-6394f1eb3d8b',datetime(1763311502, 'unixepoch'));
delete from posts where id=='351ff76e-9e3b-42ec-a0e5-6394f1eb3d8b' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('6f7ae59f-742f-4e7d-a54b-a04195fba38a','hello there','this si a  new post to check whethe the image is removed when the post image is editted','d99d5c64-2552-4af8-affa-6ca2f146e539','/postimages/6558f0a6-f073-4479-830a-6806978d818b.png', datetime(1763311706, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','created','6f7ae59f-742f-4e7d-a54b-a04195fba38a',datetime(1763311706, 'unixepoch'));
update posts set title='hello there',content='this si a  new post to check whethe the image is removed when the post image is editted',image='/postimages/665e81e0-4f14-4345-b6fc-93d212e5cfea.jpg', created_at=1763311732 where id=='6f7ae59f-742f-4e7d-a54b-a04195fba38a' and user_uuid=='d99d5c64-2552-4af8-affa-6ca2f146e539'
delete from post_categories where post_id=='6f7ae59f-742f-4e7d-a54b-a04195fba38a'
insert into activities(user_uuid,action,post_id,created_at) values('d99d5c64-2552-4af8-affa-6ca2f146e539','editted','6f7ae59f-742f-4e7d-a54b-a04195fba38a',datetime(1763311732, 'unixepoch'));
