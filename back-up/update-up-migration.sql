INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('be8dd081-935e-4365-b937-537a37253b43','stamatios.mihail@gmail.com','stamos','$2a$10$Fd.oFGenOW3jsh2cJzY5XOEHo0zvbR4XgfsnE54W9zP/PiVkfQGkW','user',2025-10-23 15:39:59.325005916 +0300 EEST m=+256.495857675,false);
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('be8dd081-935e-4365-b937-537a37253b43','58a70602-1624-4bef-a12d-97c5df4a6e58',2025-10-23 15:46:44.957934676 +0300 EEST m=+703.186014610,2025-10-23 16:16:44.957934676 +0300 EEST m=+2503.186014610,2025-10-23 16:46:44.957934676 +0300 EEST m=+4303.186014610);
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('bd6856de-a7e7-43da-acc9-289971bebeca','hello','Hi I am Stamos','be8dd081-935e-4365-b937-537a37253b43','/postimages/Picture 8.jpg', datetime(1761223637, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '58a70602-1624-4bef-a12d-97c5df4a6e58';
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('4294682f-52e2-488a-b178-a330d1a3dc3b','stamatios.mihail@gmail.com','stamos','$2a$10$FcCyVYb2kNse/Ds86BVpWevOuVPjmWbjy7.obsI4E2GSTeAGVdYx2','user',2025-10-23 15:49:13.85157104 +0300 EEST m=+27.640789298,false);
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('686f6db3-b763-4aa3-9a67-dcf47b9f286e','stamatios.mihail@gmail.com','stamos','$2a$10$LLCpmj9aGQXS86qs6yMxI.I9df6cldQp7g1uhfYLz.L8JzdQr.XRi','user',2025-10-23 15:51:18.363173334 +0300 EEST m=+70.342670331,false);
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('679d6e57-debb-455c-ac96-d8be516e92c6','stamatios.mihail@gmail.com','stamos','$2a$10$H50F0S1NAG6XwXEC0RneMulQftWZXwK7frxLkDmOy4Fm0mxKiHyxa','user',2025-10-23 15:53:09.598842225 +0300 EEST m=+56.082127147,false);
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('3475500b-e5ae-42d1-923c-bb0ece61936f','jay23061984@gmail.com','Stamos40','$2a$10$O0R0LgtbUYsfWCQgquKEgu6936v.BGZthwx8Lo.e.pCz9na.D8Gau','user',2025-10-23 15:54:22.043442914 +0300 EEST m=+134.396804014,false);
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('3475500b-e5ae-42d1-923c-bb0ece61936f','a1e1f55d-67ec-48f4-9b04-bde00d969069',2025-10-23 15:56:02.126005452 +0300 EEST m=+246.203716127,2025-10-23 16:26:02.126005452 +0300 EEST m=+2046.203716127,2025-10-23 16:56:02.126005452 +0300 EEST m=+3846.203716127);
DELETE FROM sessions WHERE cookie = 'a1e1f55d-67ec-48f4-9b04-bde00d969069';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('3475500b-e5ae-42d1-923c-bb0ece61936f','d41b22c3-d86b-4943-8436-a28f8a982ad9',2025-10-29 12:04:06.003935248 +0200 EET m=+1246.333402178,2025-10-29 12:34:06.003935248 +0200 EET m=+3046.333402178,2025-10-29 13:04:06.003935248 +0200 EET m=+4846.333402178);
DELETE FROM sessions WHERE cookie = 'd41b22c3-d86b-4943-8436-a28f8a982ad9';
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('795ace2a-1e3c-4e37-bef1-4ff401f82ce5','stamatios.mihail@gmail.com','Stamos36','','user',2025-11-01 17:50:53.11734562 +0200 EET m=+325.480438150,true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('795ace2a-1e3c-4e37-bef1-4ff401f82ce5','github','84336374')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('b4ffd870-64cd-4ff0-b2d8-14161381ae12','stamatios.mihail@gmail.com','Stamos36','','user',2025-11-01 17:53:25.47976164 +0200 EET m=+477.842854200,true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('b4ffd870-64cd-4ff0-b2d8-14161381ae12','github','84336374')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('b15f0c22-6d2e-4bc2-8228-7c853dedcce6','stamatios.mihail@gmail.com','Stamos36','','user',2025-11-01 17:55:20.340647192 +0200 EET m=+17.723825379,true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('b15f0c22-6d2e-4bc2-8228-7c853dedcce6','github','84336374')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('15da5352-742a-4142-921d-6645d1a237bd','stamatios.mihail@gmail.com','Stamos36','','user',2025-11-01 17:57:22.257827413 +0200 EET m=+9.266477909,true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('15da5352-742a-4142-921d-6645d1a237bd','github','84336374')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('3bb0b759-a9d8-49e1-abdb-e586b8e48acb','','','','user',2025-11-01 18:18:37.643065064 +0200 EET m=+50.265411932,true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('3bb0b759-a9d8-49e1-abdb-e586b8e48acb','github','0')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('3bb0b759-a9d8-49e1-abdb-e586b8e48acb','2e4006f9-3859-4c4c-9fc8-3ca2fd8e3232',2025-11-01 18:40:06.531597563 +0200 EET m=+178.530309581,2025-11-01 19:10:06.531597563 +0200 EET m=+1978.530309581,2025-11-01 19:40:06.531597563 +0200 EET m=+3778.530309581);
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('c4d656ab-a04a-4e39-8f57-c4320e77e308','nhmyum','tynum','3bb0b759-a9d8-49e1-abdb-e586b8e48acb','null', datetime(1762015240, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('3bb0b759-a9d8-49e1-abdb-e586b8e48acb','c4d656ab-a04a-4e39-8f57-c4320e77e308',true,false);
DELETE FROM sessions WHERE cookie = '2e4006f9-3859-4c4c-9fc8-3ca2fd8e3232';
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('badce9e3-a9fd-4bc3-af93-4c10f4dc7592','jay23061984@gmail.com','stamos','$2a$10$Qsclr/E4zyVaF33gY92F0OzY1VnBhJV/ILYLdWnrqEr/PeSpUG5FG','user',2025-11-01 18:42:26.194222321 +0200 EET m=+318.192934349,false);
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('badce9e3-a9fd-4bc3-af93-4c10f4dc7592','2c571edd-450d-41f9-a125-2b5b88644e05',2025-11-01 18:43:05.123365865 +0200 EET m=+357.122077993,2025-11-01 19:13:05.123365865 +0200 EET m=+2157.122077993,2025-11-01 19:43:05.123365865 +0200 EET m=+3957.122077993);
DELETE FROM sessions WHERE cookie = '2c571edd-450d-41f9-a125-2b5b88644e05';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('15da5352-742a-4142-921d-6645d1a237bd','7ed7feee-70fe-42ee-9f58-221b566ab3cc',2025-11-01 18:43:28.156978085 +0200 EET m=+380.155690103,2025-11-01 19:13:28.156978085 +0200 EET m=+2180.155690103,2025-11-01 19:43:28.156978085 +0200 EET m=+3980.155690103);
DELETE FROM sessions WHERE cookie = '7ed7feee-70fe-42ee-9f58-221b566ab3cc';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('15da5352-742a-4142-921d-6645d1a237bd','e10f2458-82fe-44bc-9900-3d943faff2f2',2025-11-01 18:45:07.24370147 +0200 EET m=+479.242413558,2025-11-01 19:15:07.24370147 +0200 EET m=+2279.242413558,2025-11-01 19:45:07.24370147 +0200 EET m=+4079.242413558);
DELETE FROM sessions WHERE cookie = 'e10f2458-82fe-44bc-9900-3d943faff2f2';
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('52872c66-d616-4de0-a743-a132c11e5fec','stamatios.mihail@gmail.com','Σταματιος Μιχαηλ','','user',2025-11-01 18:51:38.577806457 +0200 EET m=+19.076137821,true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('52872c66-d616-4de0-a743-a132c11e5fec','google','100897477443077026304')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('52872c66-d616-4de0-a743-a132c11e5fec','74eed187-d577-4725-a0d0-453e83574f8b',2025-11-01 18:51:38.66094042 +0200 EET m=+19.159271774,2025-11-01 19:21:38.66094042 +0200 EET m=+1819.159271774,2025-11-01 19:51:38.66094042 +0200 EET m=+3619.159271774);
INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES('52585846-4869-4122-8ff0-fa41e43f965f','jay_23061984@windowslive.com','Stamatis Mihail','','user',2025-11-01 19:22:12.033775221 +0200 EET m=+32.182444366,true);

	INSERT INTO social_users(user_uuid, provider, provider_user_id)
	VALUES('52585846-4869-4122-8ff0-fa41e43f965f','facebook','10240239115861947')
	ON CONFLICT(provider, provider_user_id) DO NOTHING;
	
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('52585846-4869-4122-8ff0-fa41e43f965f','03686254-9f61-4bd2-bbe0-7e5f40dd0556',2025-11-01 19:22:12.104538331 +0200 EET m=+32.253207485,2025-11-01 19:52:12.104538331 +0200 EET m=+1832.253207485,2025-11-01 20:22:12.104538331 +0200 EET m=+3632.253207485);
DELETE FROM sessions WHERE cookie = '03686254-9f61-4bd2-bbe0-7e5f40dd0556';
DELETE FROM sessions WHERE cookie = '74eed187-d577-4725-a0d0-453e83574f8b';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('52872c66-d616-4de0-a743-a132c11e5fec','d2794086-bf4b-414b-9232-ca6fc9bfef93',2025-11-01 19:24:40.294435178 +0200 EET m=+180.443104392,2025-11-01 19:54:40.294435178 +0200 EET m=+1980.443104392,2025-11-01 20:24:40.294435178 +0200 EET m=+3780.443104392);
DELETE FROM sessions WHERE cookie = 'd2794086-bf4b-414b-9232-ca6fc9bfef93';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('15da5352-742a-4142-921d-6645d1a237bd','d3205339-08a0-4261-83fc-345fd06b86bd',2025-11-01 19:24:52.601235132 +0200 EET m=+192.749904276,2025-11-01 19:54:52.601235132 +0200 EET m=+1992.749904276,2025-11-01 20:24:52.601235132 +0200 EET m=+3792.749904276);
DELETE FROM sessions WHERE cookie = 'd3205339-08a0-4261-83fc-345fd06b86bd';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('52585846-4869-4122-8ff0-fa41e43f965f','cfb11713-c050-4694-8f41-5278a860d764',2025-11-01 19:25:16.029221214 +0200 EET m=+216.177890378,2025-11-01 19:55:16.029221214 +0200 EET m=+2016.177890378,2025-11-01 20:25:16.029221214 +0200 EET m=+3816.177890378);
