delete from posts where id=='3e3e9378-95c2-4ce5-9bb0-580b9d5d9d5b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='3e3e9378-95c2-4ce5-9bb0-580b9d5d9d5b'
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('401ed19d-116b-4347-b4d4-fe32f3ea7e79','sdth','aetheqg','b52f2e16-4bde-47c1-b288-cc07eab180d5','null', datetime(1762450528, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','created post','401ed19d-116b-4347-b4d4-fe32f3ea7e79',datetime(1762450528, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('c83887c7-69da-40a0-a5b5-c3a7b1345b36','sgth','b52f2e16-4bde-47c1-b288-cc07eab180d5','401ed19d-116b-4347-b4d4-fe32f3ea7e79','2025-11-06 17:35:32.894110763 +0000 UTC m=+73.320356755');
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','c83887c7-69da-40a0-a5b5-c3a7b1345b36',datetime(1762450532, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c83887c7-69da-40a0-a5b5-c3a7b1345b36',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','c83887c7-69da-40a0-a5b5-c3a7b1345b36',false);
DELETE FROM sessions WHERE cookie = 'ffbc262e-b393-478c-bfdd-e65a5a863179';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1aac7440-4b9c-40de-871a-bb4a19c49ba2','2025-11-06 19:13:41.736350268 +0000 UTC m=+15.117270886','2025-11-06 19:43:41.736350268 +0000 UTC m=+1815.117270886','2025-11-06 20:13:41.736350268 +0000 UTC m=+3615.117270886');
DELETE FROM sessions WHERE cookie = 'cdcd8168-a92d-4e88-9b9a-c6e13e682e0a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('b52f2e16-4bde-47c1-b288-cc07eab180d5','6716c8d6-a36f-49de-9ab5-198179eb5b2e','2025-11-06 19:13:54.013240619 +0000 UTC m=+27.394161243','2025-11-06 19:43:54.013240619 +0000 UTC m=+1827.394161243','2025-11-06 20:13:54.013240619 +0000 UTC m=+3627.394161243');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36','gsergh','aerth','b52f2e16-4bde-47c1-b288-cc07eab180d5','null', datetime(1762456439, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','created post','3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36',datetime(1762456439, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('738dccf1-fe8d-4f91-8fcb-e310cf608ca3','sdfbhgawet','b52f2e16-4bde-47c1-b288-cc07eab180d5','3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36','2025-11-06 19:14:02.820760816 +0000 UTC m=+36.201681452');
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456442, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456444, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456480, 'unixepoch'));
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456481, 'unixepoch'));
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456482, 'unixepoch'));
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456483, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('13835e42-530d-47bb-83e8-1309ed35d4fb','sdth','sdth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762456493, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','13835e42-530d-47bb-83e8-1309ed35d4fb',datetime(1762456493, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('f2f54c56-c36c-482b-98d0-a84b6ffdbe12','saeth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','13835e42-530d-47bb-83e8-1309ed35d4fb','2025-11-06 19:14:56.624527842 +0000 UTC m=+21.129461507');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',datetime(1762456496, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked your comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',datetime(1762456505, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','13835e42-530d-47bb-83e8-1309ed35d4fb',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked your post','13835e42-530d-47bb-83e8-1309ed35d4fb',false);
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked post','13835e42-530d-47bb-83e8-1309ed35d4fb',datetime(1762456632, 'unixepoch'));
delete from reactions where comment_id=='f2f54c56-c36c-482b-98d0-a84b6ffdbe12' and user_uuid='b52f2e16-4bde-47c1-b288-cc07eab180d5';
delete from notifications where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='liked your comment' and post_id=='f2f54c56-c36c-482b-98d0-a84b6ffdbe12';
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='liked comment' and comment_id=='f2f54c56-c36c-482b-98d0-a84b6ffdbe12'
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','disliked your comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','disliked comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',datetime(1762456698, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('1a05a988-c986-4e07-82dd-f3e6dae3d5f7','aerhy','aserhy','b52f2e16-4bde-47c1-b288-cc07eab180d5','null', datetime(1762456729, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','created post','1a05a988-c986-4e07-82dd-f3e6dae3d5f7',datetime(1762456729, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('cea6a388-27ba-4ecd-a02d-a169b1cead97','gsethqwetnhb','b52f2e16-4bde-47c1-b288-cc07eab180d5','1a05a988-c986-4e07-82dd-f3e6dae3d5f7','2025-11-06 19:18:53.125728289 +0000 UTC m=+38.060470834');
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456733, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456744, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and post_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456774, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and post_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456886, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456907, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456913, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456935, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456941, 'unixepoch'));
delete from posts where id=='1a05a988-c986-4e07-82dd-f3e6dae3d5f7' and user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5'
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='created post' and post_id=='1a05a988-c986-4e07-82dd-f3e6dae3d5f7'
delete from posts where id=='13835e42-530d-47bb-83e8-1309ed35d4fb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='13835e42-530d-47bb-83e8-1309ed35d4fb'
delete from posts where id=='3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36' and user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5'
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='created post' and post_id=='3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36'
delete from posts where id=='401ed19d-116b-4347-b4d4-fe32f3ea7e79' and user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5'
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='created post' and post_id=='401ed19d-116b-4347-b4d4-fe32f3ea7e79'
DELETE FROM sessions WHERE cookie = '1aac7440-4b9c-40de-871a-bb4a19c49ba2';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','e90109ef-01f8-4a02-bead-dfb5f68ca994','2025-11-06 19:26:51.801996239 +0000 UTC m=+336.441682985','2025-11-06 19:56:51.801996239 +0000 UTC m=+2136.441682985','2025-11-06 20:26:51.801996239 +0000 UTC m=+3936.441682985');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('04907e29-82c3-4e36-b054-4807d9d8f71a','awrhqa','astehag','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457219, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457219, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457223 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457223, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457227 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457227, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457232 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457232, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457241 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457241, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('2d18b84a-4eb5-4fcb-ba72-2c32c3ea276c','dryh','sfryjw','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457252, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','2d18b84a-4eb5-4fcb-ba72-2c32c3ea276c',datetime(1762457252, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('b6d7a798-34d5-4719-812d-144d814266b7','afr','arfhg','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457359, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','b6d7a798-34d5-4719-812d-144d814266b7',datetime(1762457359, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('6ce2e162-efa4-480f-ba09-e7d0682fe982','asrgh','awrgh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457525, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','6ce2e162-efa4-480f-ba09-e7d0682fe982',datetime(1762457525, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('30ab37d5-8491-4ab3-92be-7706d28403c0','adtrh','aerh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457576, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','30ab37d5-8491-4ab3-92be-7706d28403c0',datetime(1762457576, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('49531461-b218-4818-be59-2159632c317f','ASDERG','ASRH','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457951, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','49531461-b218-4818-be59-2159632c317f',datetime(1762457951, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'e90109ef-01f8-4a02-bead-dfb5f68ca994';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1df0a2ba-d8da-47f3-ad20-955b6d62c2b1','2025-11-06 19:46:01.023566741 +0000 UTC m=+18.060011185','2025-11-06 20:16:01.023566741 +0000 UTC m=+1818.060011185','2025-11-06 20:26:51.801996239 +0000 UTC');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('35b478f3-ec04-4fef-9a81-b39e973cdddc','asdfrh','asrgh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762458364, 'unixepoch'));
insert into post_categories (post_id,category_id) values('35b478f3-ec04-4fef-9a81-b39e973cdddc',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','35b478f3-ec04-4fef-9a81-b39e973cdddc',datetime(1762458364, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '1df0a2ba-d8da-47f3-ad20-955b6d62c2b1';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1d7e1571-4d84-4b22-92f9-f7e0cf5f2f8d','2025-11-06 20:25:58.825992861 +0000 UTC m=+1812.349046225','2025-11-06 20:55:58.825992861 +0000 UTC m=+3612.349046225','2025-11-06 21:25:58.825992861 +0000 UTC m=+5412.349046225');
insert into comments(id,content,user_uuid,post_id,created_at) values('466ef836-aaab-4fc3-af41-ffde9a61c3be','sdfrbgqwertfbh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','35b478f3-ec04-4fef-9a81-b39e973cdddc','2025-11-06 20:26:02.365686422 +0000 UTC m=+1815.888739800');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','466ef836-aaab-4fc3-af41-ffde9a61c3be',datetime(1762460762, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '1d7e1571-4d84-4b22-92f9-f7e0cf5f2f8d';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','fd7fd069-4442-4475-ac7f-bdf128d96633','2025-11-06 20:46:15.568708559 +0000 UTC m=+3029.091761918','2025-11-06 21:16:15.568708559 +0000 UTC m=+4829.091761918','2025-11-06 21:25:58.825992861 +0000 UTC');
delete from posts where id=='35b478f3-ec04-4fef-9a81-b39e973cdddc' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='35b478f3-ec04-4fef-9a81-b39e973cdddc'
DELETE FROM sessions WHERE cookie = 'fd7fd069-4442-4475-ac7f-bdf128d96633';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','8c317ca7-025f-4e1a-8139-507e9efe7399','2025-11-06 21:15:50.772392778 +0000 UTC m=+4804.295446140','2025-11-06 21:45:50.772392778 +0000 UTC m=+6604.295446140','2025-11-06 21:25:58.825992861 +0000 UTC');
insert into comments(id,content,user_uuid,post_id,created_at) values('693f00ff-40c7-403a-9868-73aea9aab8b3','hello','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','49531461-b218-4818-be59-2159632c317f','2025-11-06 21:15:55.725350027 +0000 UTC m=+4809.248403394');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','693f00ff-40c7-403a-9868-73aea9aab8b3',datetime(1762463755, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '8c317ca7-025f-4e1a-8139-507e9efe7399';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','ee2ef945-ade0-4c0a-be32-6454f914d86c','2025-11-06 21:40:27.714788437 +0000 UTC m=+6281.237841797','2025-11-06 22:10:27.714788437 +0000 UTC m=+8081.237841797','2025-11-06 22:40:27.714788437 +0000 UTC m=+9881.237841797');
DELETE FROM sessions WHERE cookie = 'ee2ef945-ade0-4c0a-be32-6454f914d86c';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','984d2eac-a3e2-4772-8956-96b7ee6eb834','2025-11-07 12:31:38.167484827 +0000 UTC m=+70.714857019','2025-11-07 13:01:38.167484827 +0000 UTC m=+1870.714857019','2025-11-07 13:31:38.167484827 +0000 UTC m=+3670.714857019');
DELETE FROM sessions WHERE cookie = '984d2eac-a3e2-4772-8956-96b7ee6eb834';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','04d33dcc-6322-474c-b84e-1525dcbeb3cf','2025-11-07 13:36:25.126605576 +0000 UTC m=+3957.673977773','2025-11-07 14:06:25.126605576 +0000 UTC m=+5757.673977773','2025-11-07 14:36:25.126605576 +0000 UTC m=+7557.673977773');
DELETE FROM sessions WHERE cookie = '04d33dcc-6322-474c-b84e-1525dcbeb3cf';
DELETE FROM sessions WHERE cookie = '6716c8d6-a36f-49de-9ab5-198179eb5b2e';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('b52f2e16-4bde-47c1-b288-cc07eab180d5','72d13ca5-96c7-4be8-91a6-4c93a6d48880','2025-11-07 13:37:27.973009232 +0000 UTC m=+4020.520381430','2025-11-07 14:07:27.973009232 +0000 UTC m=+5820.520381430','2025-11-07 14:37:27.973009232 +0000 UTC m=+7620.520381430');
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','d271d2b7-2fc5-4737-b5cf-6ea55a8575fc','2025-11-07 13:40:01.466106002 +0000 UTC m=+4174.013478197','2025-11-07 14:10:01.466106002 +0000 UTC m=+5974.013478197','2025-11-07 14:40:01.466106002 +0000 UTC m=+7774.013478197');
DELETE FROM sessions WHERE cookie = 'd271d2b7-2fc5-4737-b5cf-6ea55a8575fc';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','b95f4e86-eeea-42f0-82d4-fcf1e3f55a6e','2025-11-07 13:40:14.574845902 +0000 UTC m=+4187.122218094','2025-11-07 14:10:14.574845902 +0000 UTC m=+5987.122218094','2025-11-07 14:40:14.574845902 +0000 UTC m=+7787.122218094');
insert into comments(id,content,user_uuid,post_id,created_at) values('79673931-2312-4a6c-9722-0ec167d2ee31','hello','b52f2e16-4bde-47c1-b288-cc07eab180d5','49531461-b218-4818-be59-2159632c317f','2025-11-07 13:40:26.40324346 +0000 UTC m=+4198.950615652');
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on your post','49531461-b218-4818-be59-2159632c317f',false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','79673931-2312-4a6c-9722-0ec167d2ee31',datetime(1762522826, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','693f00ff-40c7-403a-9868-73aea9aab8b3',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','693f00ff-40c7-403a-9868-73aea9aab8b3',datetime(1762522943, 'unixepoch'));
delete from reactions where comment_id=='693f00ff-40c7-403a-9868-73aea9aab8b3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='693f00ff-40c7-403a-9868-73aea9aab8b3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','693f00ff-40c7-403a-9868-73aea9aab8b3',false,true);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','693f00ff-40c7-403a-9868-73aea9aab8b3',datetime(1762522945, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','79673931-2312-4a6c-9722-0ec167d2ee31',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','79673931-2312-4a6c-9722-0ec167d2ee31',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','79673931-2312-4a6c-9722-0ec167d2ee31',datetime(1762522946, 'unixepoch'));
update notifications set seen=true where id=='2' 
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('daa7cec4-2d40-41f1-a3ae-b5f2f7e89d48','sdbth','aerth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523194, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','daa7cec4-2d40-41f1-a3ae-b5f2f7e89d48',datetime(1762523194, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('c78f944a-9882-4a60-8431-c20d7ff1550d','<srhg','<asrgh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','/postimages/doggy.png', datetime(1762523232, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762523232, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('6971b518-fe6a-4cbc-8381-888e892f811f','saeth','awerth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523545, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762523545, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('8e068d56-b3df-468b-b9d9-00dd5ea8c681','asdh','adth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523620, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','8e068d56-b3df-468b-b9d9-00dd5ea8c681',datetime(1762523620, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('7865f667-4979-4bb7-855a-9a61b525a9f6','jsfgtj','xfgj','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523647, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','7865f667-4979-4bb7-855a-9a61b525a9f6',datetime(1762523647, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'b95f4e86-eeea-42f0-82d4-fcf1e3f55a6e';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','b7d8921e-35ca-46ae-a127-c5101d5669e9','2025-11-07 13:55:50.023215861 +0000 UTC m=+213.977410542','2025-11-07 14:25:50.023215861 +0000 UTC m=+2013.977410542','2025-11-07 14:40:14.574845902 +0000 UTC');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('01febf08-ded7-4744-8fd4-388bd06ff727','aetr','sdjt','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523757, 'unixepoch'));
insert into post_categories (post_id,category_id) values('01febf08-ded7-4744-8fd4-388bd06ff727',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','01febf08-ded7-4744-8fd4-388bd06ff727',datetime(1762523757, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('cc87c6d5-74f1-4c79-9ac9-aec322d499cb','sxfyj','xfgnj','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523766, 'unixepoch'));
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',3);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762523766, 'unixepoch'));
update posts set title='sxfyj',content='xfgnj', created_at=1762523903 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762523903, 'unixepoch'));
update posts set title='sxfyj',content='xfgnj', created_at=1762523941 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762523941, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'b7d8921e-35ca-46ae-a127-c5101d5669e9';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','6a2dff82-283d-4b47-ad7e-142f65ba7c98','2025-11-07 14:27:03.706778845 +0000 UTC m=+2087.660973525','2025-11-07 14:57:03.706778845 +0000 UTC m=+3887.660973525','2025-11-07 15:27:03.706778845 +0000 UTC m=+5687.660973525');
update posts set title='sxfyj',content='hello gpapadopoulos', created_at=1762525770 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762525770, 'unixepoch'));
update posts set title='new title',content='hello gpapadopoulos', created_at=1762525781 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762525781, 'unixepoch'));
update posts set title='new title',content='hello gpapadopoulos',image='/postimages/doggy.png', created_at=1762525807 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762525807, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '6a2dff82-283d-4b47-ad7e-142f65ba7c98';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1f8e39dd-9a80-4ef3-9646-0251872d1623','2025-11-07 14:42:55.046401167 +0000 UTC m=+3039.000595847','2025-11-07 15:12:55.046401167 +0000 UTC m=+4839.000595847','2025-11-07 15:27:03.706778845 +0000 UTC');
DELETE FROM sessions WHERE cookie = '1f8e39dd-9a80-4ef3-9646-0251872d1623';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','0033ac7e-306f-42b5-a8a9-59f665c3f680','2025-11-07 14:58:46.574295802 +0000 UTC m=+3990.528490484','2025-11-07 15:28:46.574295802 +0000 UTC m=+5790.528490484','2025-11-07 15:27:03.706778845 +0000 UTC');
DELETE FROM sessions WHERE cookie = '0033ac7e-306f-42b5-a8a9-59f665c3f680';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','d0d4d4ce-2f4c-4f48-b827-85ca8b8a0d0c','2025-11-07 15:00:59.559387784 +0000 UTC m=+4123.513582464','2025-11-07 15:30:59.559387784 +0000 UTC m=+5923.513582464','2025-11-07 16:00:59.559387784 +0000 UTC m=+7723.513582464');
update posts set title='new title',content='hello ', created_at=1762527813 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762527813, 'unixepoch'));
update posts set title='<srhg',content='<asrghfasrg', created_at=1762527864 where id=='c78f944a-9882-4a60-8431-c20d7ff1550d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d'
insert into post_categories (post_id,category_id) values('c78f944a-9882-4a60-8431-c20d7ff1550d',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762527864, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'd0d4d4ce-2f4c-4f48-b827-85ca8b8a0d0c';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','e3275bb9-7ef5-4398-b5ef-6bbbff557dc8','2025-11-07 15:15:59.601519863 +0000 UTC m=+5023.555714550','2025-11-07 15:45:59.601519863 +0000 UTC m=+6823.555714550','2025-11-07 16:00:59.559387784 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'e3275bb9-7ef5-4398-b5ef-6bbbff557dc8';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','67bd5257-0483-413c-997d-d442c4d872c1','2025-11-07 15:25:53.834414303 +0000 UTC m=+5617.788608984','2025-11-07 15:55:53.834414303 +0000 UTC m=+7417.788608984','2025-11-07 16:25:53.834414303 +0000 UTC m=+9217.788608984');
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('b52f2e16-4bde-47c1-b288-cc07eab180d5','7da5b22d-0ee7-431b-95e4-ee2ec3d8d220','2025-11-07 15:29:20.47869782 +0000 UTC m=+5824.432892506','2025-11-07 15:59:20.47869782 +0000 UTC m=+7624.432892506','2025-11-07 16:29:20.47869782 +0000 UTC m=+9424.432892506');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('2a959f77-e3d7-4933-bc9e-79a95f39b916','sdhsfgnjdtum,k','fghkdfgjhdfghkdgk','b52f2e16-4bde-47c1-b288-cc07eab180d5','null', datetime(1762529375, 'unixepoch'));
insert into post_categories (post_id,category_id) values('2a959f77-e3d7-4933-bc9e-79a95f39b916',4);
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','created post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762529375, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('5a768b0c-3361-490f-a72e-3dd344879b73','hrloo','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cc87c6d5-74f1-4c79-9ac9-aec322d499cb','2025-11-07 15:32:19.593300793 +0000 UTC m=+6003.547495474');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','5a768b0c-3361-490f-a72e-3dd344879b73',datetime(1762529539, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','b6d7a798-34d5-4719-812d-144d814266b7',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked your post','b6d7a798-34d5-4719-812d-144d814266b7',false);
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked post','b6d7a798-34d5-4719-812d-144d814266b7',datetime(1762529661, 'unixepoch'));
delete from reactions where post_id=='b6d7a798-34d5-4719-812d-144d814266b7' and user_uuid='b52f2e16-4bde-47c1-b288-cc07eab180d5';
delete from notifications where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='liked your post' and post_id=='b6d7a798-34d5-4719-812d-144d814266b7';
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='liked post' and post_id=='b6d7a798-34d5-4719-812d-144d814266b7'
insert into reactions (user_uuid,post_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','b6d7a798-34d5-4719-812d-144d814266b7',false,true);
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','disliked your post','b6d7a798-34d5-4719-812d-144d814266b7',false);
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','disliked post','b6d7a798-34d5-4719-812d-144d814266b7',datetime(1762529662, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('a243a753-ab20-47e3-8e88-136e861d2f1b','hello','b52f2e16-4bde-47c1-b288-cc07eab180d5','b6d7a798-34d5-4719-812d-144d814266b7','2025-11-07 15:34:29.061202251 +0000 UTC m=+6133.015396938');
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on your post','b6d7a798-34d5-4719-812d-144d814266b7',false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','a243a753-ab20-47e3-8e88-136e861d2f1b',datetime(1762529669, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','a243a753-ab20-47e3-8e88-136e861d2f1b',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked comment','a243a753-ab20-47e3-8e88-136e861d2f1b',datetime(1762529670, 'unixepoch'));
delete from reactions where comment_id=='a243a753-ab20-47e3-8e88-136e861d2f1b' and user_uuid='b52f2e16-4bde-47c1-b288-cc07eab180d5';
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='liked comment' and comment_id=='a243a753-ab20-47e3-8e88-136e861d2f1b'
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','a243a753-ab20-47e3-8e88-136e861d2f1b',false,true);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','disliked comment','a243a753-ab20-47e3-8e88-136e861d2f1b',datetime(1762529671, 'unixepoch'));
delete from reactions where comment_id=='a243a753-ab20-47e3-8e88-136e861d2f1b' and user_uuid='b52f2e16-4bde-47c1-b288-cc07eab180d5';
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='disliked comment' and comment_id=='a243a753-ab20-47e3-8e88-136e861d2f1b'
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','a243a753-ab20-47e3-8e88-136e861d2f1b',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked comment','a243a753-ab20-47e3-8e88-136e861d2f1b',datetime(1762529677, 'unixepoch'));
update notifications set seen=true where id=='5' 
DELETE FROM sessions WHERE cookie = '67bd5257-0483-413c-997d-d442c4d872c1';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','be3e026a-7742-49f6-aef9-790ddd0fe655','2025-11-07 15:55:02.957392647 +0000 UTC m=+7366.911587330','2025-11-07 16:25:02.957392647 +0000 UTC m=+9166.911587330','2025-11-07 16:25:53.834414303 +0000 UTC');
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','49531461-b218-4818-be59-2159632c317f',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','49531461-b218-4818-be59-2159632c317f',datetime(1762530906, 'unixepoch'));
delete from reactions where post_id=='49531461-b218-4818-be59-2159632c317f' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='49531461-b218-4818-be59-2159632c317f'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762531767, 'unixepoch'));
delete from reactions where post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762531769, 'unixepoch'));
delete from reactions where post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762531771, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '7da5b22d-0ee7-431b-95e4-ee2ec3d8d220';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('b52f2e16-4bde-47c1-b288-cc07eab180d5','4df0de4c-7af1-484c-a016-99ed5ba931fe','2025-11-07 16:09:47.915628545 +0000 UTC m=+8251.869823227','2025-11-07 16:39:47.915628545 +0000 UTC m=+10051.869823227','2025-11-07 17:09:47.915628545 +0000 UTC m=+11851.869823227');
insert into reactions (user_uuid,post_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked your post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',false);
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762531792, 'unixepoch'));
update notifications set seen=true where id=='6' 
DELETE FROM sessions WHERE cookie = 'be3e026a-7742-49f6-aef9-790ddd0fe655';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','db383814-0139-450c-83d7-1a7687ca7d6c','2025-11-07 16:10:36.744239027 +0000 UTC m=+8300.698433708','2025-11-07 16:40:36.744239027 +0000 UTC m=+10100.698433708','2025-11-07 16:25:53.834414303 +0000 UTC');
delete from posts where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
delete from posts where id=='7865f667-4979-4bb7-855a-9a61b525a9f6' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='7865f667-4979-4bb7-855a-9a61b525a9f6'
delete from posts where id=='01febf08-ded7-4744-8fd4-388bd06ff727' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='01febf08-ded7-4744-8fd4-388bd06ff727'
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('e6f65f38-d3ba-4301-b02f-f44deaf5e095','jdfghjdyhk','dfyhjdfgjdfyj','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762531952, 'unixepoch'));
insert into post_categories (post_id,category_id) values('e6f65f38-d3ba-4301-b02f-f44deaf5e095',3);
insert into post_categories (post_id,category_id) values('e6f65f38-d3ba-4301-b02f-f44deaf5e095',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762531952, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'db383814-0139-450c-83d7-1a7687ca7d6c';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2c7d120c-eecd-448b-b0b4-8c9880b0e59b','2025-11-07 16:53:08.262738176 +0000 UTC m=+9468.942739467','2025-11-07 17:23:08.262738176 +0000 UTC m=+11268.942739467','2025-11-07 17:53:08.262738176 +0000 UTC m=+13068.942739467');
insert into comments(id,content,user_uuid,post_id,created_at) values('46619680-c9a0-4e41-b9ae-0ea719314793','hello
','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','e6f65f38-d3ba-4301-b02f-f44deaf5e095','2025-11-07 16:53:15.83026723 +0000 UTC m=+9476.510268526');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','46619680-c9a0-4e41-b9ae-0ea719314793',datetime(1762534395, 'unixepoch'));
update posts set title='jdfghjdyhk',content='hello', created_at=1762534581 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762534581, 'unixepoch'));
update posts set title='jdfghjdyhk',content='hello',image='/postimages/doggy.png', created_at=1762534587 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762534587, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '2c7d120c-eecd-448b-b0b4-8c9880b0e59b';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2cf20cd6-f4d0-4c78-9b61-29666a8335c5','2025-11-07 17:45:33.279048383 +0000 UTC m=+12100.267731359','2025-11-07 18:15:33.279048383 +0000 UTC m=+13900.267731359','2025-11-07 18:45:33.279048383 +0000 UTC m=+15700.267731359');
DELETE FROM sessions WHERE cookie = '4df0de4c-7af1-484c-a016-99ed5ba931fe';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('b52f2e16-4bde-47c1-b288-cc07eab180d5','9df56e65-ef43-465c-8f37-9984b121c47b','2025-11-07 17:53:03.218550864 +0000 UTC m=+12550.207233844','2025-11-07 18:23:03.218550864 +0000 UTC m=+14350.207233844','2025-11-07 18:53:03.218550864 +0000 UTC m=+16150.207233844');
DELETE FROM sessions WHERE cookie = '2cf20cd6-f4d0-4c78-9b61-29666a8335c5';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','93852e61-f463-46fd-89e0-695b13492652','2025-11-07 18:02:21.698423029 +0000 UTC m=+13108.687106012','2025-11-07 18:32:21.698423029 +0000 UTC m=+14908.687106012','2025-11-07 18:45:33.279048383 +0000 UTC');
DELETE FROM sessions WHERE cookie = '93852e61-f463-46fd-89e0-695b13492652';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','9e799dc8-bed3-4cee-aebb-aa783bad39cf','2025-11-07 18:56:57.754709566 +0000 UTC m=+21.345480091','2025-11-07 19:26:57.754709566 +0000 UTC m=+1821.345480091','2025-11-07 19:56:57.754709566 +0000 UTC m=+3621.345480091');
DELETE FROM sessions WHERE cookie = '9e799dc8-bed3-4cee-aebb-aa783bad39cf';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','f28aecaa-c508-48e7-b607-c8e6ce67f109','2025-11-07 19:12:18.746565795 +0000 UTC m=+65.791621303','2025-11-07 19:42:18.746565795 +0000 UTC m=+1865.791621303','2025-11-07 19:56:57.754709566 +0000 UTC');
update posts set title='jdfghjdyhk',content='hello there ', created_at=1762542968 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into post_categories (post_id,category_id) values('e6f65f38-d3ba-4301-b02f-f44deaf5e095',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762542968, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'f28aecaa-c508-48e7-b607-c8e6ce67f109';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','feafb620-284a-426c-81e7-816345c98a9a','2025-11-07 19:55:16.117297994 +0000 UTC m=+2426.147135471','2025-11-07 20:25:16.117297994 +0000 UTC m=+4226.147135471','2025-11-07 20:55:16.117297994 +0000 UTC m=+6026.147135471');
update posts set title='jdfghjdyhk',content='hello ', created_at=1762545324 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762545324, 'unixepoch'));
update posts set title='jdfghjdyhk',content='hello there', created_at=1762545451 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762545451, 'unixepoch'));
update posts set title='jdfghjdyhk',content='hello there ba', created_at=1762545492 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762545492, 'unixepoch'));
update posts set title='jdfghjdyhk',content='hello there', created_at=1762545556 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762545556, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'feafb620-284a-426c-81e7-816345c98a9a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','d442b2c7-c4d1-4d1b-a6be-ec73abc8cca5','2025-11-10 18:34:34.694867147 +0200 EET m=+31.876633562','2025-11-10 19:04:34.694867147 +0200 EET m=+1831.876633562','2025-11-10 19:34:34.694867147 +0200 EET m=+3631.876633562');
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','e6f65f38-d3ba-4301-b02f-f44deaf5e095',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762792489, 'unixepoch'));
update posts set title='jdfghjdyhk',content='hello there new ', created_at=1762792497 where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','e6f65f38-d3ba-4301-b02f-f44deaf5e095',datetime(1762792497, 'unixepoch'));
update posts set title='this is a new title',content='awerth', created_at=1762792506 where id=='6971b518-fe6a-4cbc-8381-888e892f811f' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792506, 'unixepoch'));
update posts set title='is this a new title'awerth'',content=1762792519, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
update posts set title='is this a new title'awerth'',content=1762792519, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792519, 'unixepoch'));
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792519, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well'',content=1762792536, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792536, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well'',content=1762792536, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792536, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792548, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792548, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792548, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792548, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content='/postimages/damo.2.jpg',image=1762792556, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792556, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content='/postimages/damo.2.jpg',image=1762792556, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792556, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792561, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792561, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792561, 'unixepoch'));
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792561, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792569, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792569, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792569, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792569, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792578, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792578, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792578, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792578, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792583, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792583, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',4);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',3);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792583, 'unixepoch'));
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',4);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',3);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792583, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792733, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792733, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792733, 'unixepoch'));
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792733, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792751, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792751, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792751, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792751, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792754, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792754, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792754, 'unixepoch'));
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792754, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792758, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',3);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792758, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792758, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',3);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792758, 'unixepoch'));
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792771, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
update posts set title='is this a new title'lets change the content as well, and lets add a category as well'',content=1762792771, created_at='6971b518-fe6a-4cbc-8381-888e892f811f' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',4);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',3);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792771, 'unixepoch'));
delete from post_categories where post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',4);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',3);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',2);
insert into post_categories (post_id,category_id) values('6971b518-fe6a-4cbc-8381-888e892f811f',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762792771, 'unixepoch'));
update posts set title='<srhg',content='<asrghfasrg', created_at=1762792786 where id=='c78f944a-9882-4a60-8431-c20d7ff1550d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d'
insert into post_categories (post_id,category_id) values('c78f944a-9882-4a60-8431-c20d7ff1550d',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762792786, 'unixepoch'));
delete from posts where id=='6971b518-fe6a-4cbc-8381-888e892f811f' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='6971b518-fe6a-4cbc-8381-888e892f811f'
delete from posts where id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='e6f65f38-d3ba-4301-b02f-f44deaf5e095'
update posts set title='asdh',content='adth',image='/postimages/damo.1.jpg', created_at=1762792944 where id=='8e068d56-b3df-468b-b9d9-00dd5ea8c681' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='8e068d56-b3df-468b-b9d9-00dd5ea8c681'
insert into post_categories (post_id,category_id) values('8e068d56-b3df-468b-b9d9-00dd5ea8c681',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','8e068d56-b3df-468b-b9d9-00dd5ea8c681',datetime(1762792944, 'unixepoch'));
delete from posts where id=='8e068d56-b3df-468b-b9d9-00dd5ea8c681' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='8e068d56-b3df-468b-b9d9-00dd5ea8c681'
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('577937a5-b834-4c13-93a5-c4156f5d402a','cgnsh','dgznnzdgn','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762793000, 'unixepoch'));
insert into post_categories (post_id,category_id) values('577937a5-b834-4c13-93a5-c4156f5d402a',3);
insert into post_categories (post_id,category_id) values('577937a5-b834-4c13-93a5-c4156f5d402a',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','577937a5-b834-4c13-93a5-c4156f5d402a',datetime(1762793000, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('3291cb11-670e-46d2-8f0f-2628bd6db0f9','hello there','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 18:45:28.969695514 +0200 EET m=+410.492961296');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','3291cb11-670e-46d2-8f0f-2628bd6db0f9',datetime(1762793128, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'd442b2c7-c4d1-4d1b-a6be-ec73abc8cca5';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','f67b99a3-4e6d-400e-b8fa-feeea09b326f','2025-11-10 23:05:20.131449633 +0200 EET m=+15.191132041','2025-11-10 23:35:20.131449633 +0200 EET m=+1815.191132041','2025-11-11 00:05:20.131449633 +0200 EET m=+3615.191132041');
update comments set content='lets see what happens', created_at=1762808739 where id=='3291cb11-670e-46d2-8f0f-2628bd6db0f9' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','3291cb11-670e-46d2-8f0f-2628bd6db0f9',datetime(1762808739, 'unixepoch'));
update comments set content='i dont want this kind of response', created_at=1762808768 where id=='3291cb11-670e-46d2-8f0f-2628bd6db0f9' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','3291cb11-670e-46d2-8f0f-2628bd6db0f9',datetime(1762808768, 'unixepoch'));
update posts set title='cgnsh',content='dgznnzdgn', created_at=1762808808 where id=='577937a5-b834-4c13-93a5-c4156f5d402a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='577937a5-b834-4c13-93a5-c4156f5d402a'
insert into post_categories (post_id,category_id) values('577937a5-b834-4c13-93a5-c4156f5d402a',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','577937a5-b834-4c13-93a5-c4156f5d402a',datetime(1762808808, 'unixepoch'));
update comments set content='so what is going on excaclty1762808884', created_at='3291cb11-670e-46d2-8f0f-2628bd6db0f9' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','3291cb11-670e-46d2-8f0f-2628bd6db0f9',datetime(1762808884, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('753b02ac-87b5-44c4-bfc0-718b67e0e028','hello','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:16:31.863918277 +0200 EET m=+671.370509636');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','753b02ac-87b5-44c4-bfc0-718b67e0e028',datetime(1762809391, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('7024619b-c141-4490-9c01-eb823a66b992','hello','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:16:54.083442908 +0200 EET m=+693.590034267');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','7024619b-c141-4490-9c01-eb823a66b992',datetime(1762809414, 'unixepoch'));
update posts set title='cgnsh',content='whats happening here1762809565', created_at='577937a5-b834-4c13-93a5-c4156f5d402a' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
delete from post_categories where post_id=='577937a5-b834-4c13-93a5-c4156f5d402a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','577937a5-b834-4c13-93a5-c4156f5d402a',datetime(1762809565, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'f67b99a3-4e6d-400e-b8fa-feeea09b326f';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','bca39b6d-94aa-44d2-9714-f347d210ba60','2025-11-10 23:22:23.804939909 +0200 EET m=+1015.056076734','2025-11-10 23:52:23.804939909 +0200 EET m=+2815.056076734','2025-11-11 00:05:20.131449633 +0200 +0200');
update posts set title='cgnsh',content='hello there', created_at=1762809752 where id=='577937a5-b834-4c13-93a5-c4156f5d402a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='577937a5-b834-4c13-93a5-c4156f5d402a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','577937a5-b834-4c13-93a5-c4156f5d402a',datetime(1762809752, 'unixepoch'));
update comments set content='whats happening1762809803', created_at='753b02ac-87b5-44c4-bfc0-718b67e0e028' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','753b02ac-87b5-44c4-bfc0-718b67e0e028',datetime(1762809803, 'unixepoch'));
update comments set content='everything seems to be good', created_at=1762809816 where id=='753b02ac-87b5-44c4-bfc0-718b67e0e028' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','753b02ac-87b5-44c4-bfc0-718b67e0e028',datetime(1762809816, 'unixepoch'));
delete from comments where id=='7024619b-c141-4490-9c01-eb823a66b992' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from comments where id=='753b02ac-87b5-44c4-bfc0-718b67e0e028' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from comments where id=='3291cb11-670e-46d2-8f0f-2628bd6db0f9' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into comments(id,content,user_uuid,post_id,created_at) values('a633d341-6cae-4ef4-a02c-e97ec0bd06a2','hello there','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:28:31.223592145 +0200 EET m=+1373.618866357');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','a633d341-6cae-4ef4-a02c-e97ec0bd06a2',datetime(1762810111, 'unixepoch'));
delete from comments where id=='a633d341-6cae-4ef4-a02c-e97ec0bd06a2' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into comments(id,content,user_uuid,post_id,created_at) values('d1c206d8-5305-4721-87fd-283b9a79267d','hello again','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:28:39.92174141 +0200 EET m=+1381.509242509');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','d1c206d8-5305-4721-87fd-283b9a79267d',datetime(1762810119, 'unixepoch'));
delete from comments where id=='d1c206d8-5305-4721-87fd-283b9a79267d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into comments(id,content,user_uuid,post_id,created_at) values('eaeba4a2-30d2-4df7-9964-90d618be612e','hello there','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:32:20.565207083 +0200 EET m=+1597.406386993');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','eaeba4a2-30d2-4df7-9964-90d618be612e',datetime(1762810340, 'unixepoch'));
delete from comments where id=='eaeba4a2-30d2-4df7-9964-90d618be612e' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into comments(id,content,user_uuid,post_id,created_at) values('df1b5443-5ecd-4e23-bd5f-68008f677cc1','hello again','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:33:13.952262319 +0200 EET m=+1649.410583945');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','df1b5443-5ecd-4e23-bd5f-68008f677cc1',datetime(1762810393, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('6e1b8212-c52b-4d0c-bb3a-d2a5160629ad','hello again','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:33:25.24048141 +0200 EET m=+1660.698803036');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','6e1b8212-c52b-4d0c-bb3a-d2a5160629ad',datetime(1762810405, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'bca39b6d-94aa-44d2-9714-f347d210ba60';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','fedf7f58-ddfd-44ba-ba1c-87c04effdc4d','2025-11-10 23:37:48.93110938 +0200 EET m=+1918.115288506','2025-11-11 00:07:48.93110938 +0200 EET m=+3718.115288506','2025-11-11 00:05:20.131449633 +0200 +0200');
delete from comments where id=='df1b5443-5ecd-4e23-bd5f-68008f677cc1' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from comments where id=='6e1b8212-c52b-4d0c-bb3a-d2a5160629ad' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into comments(id,content,user_uuid,post_id,created_at) values('78077d6b-e7fe-401f-9a97-5c08cef36f15','hello there how are you'4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-10 23:38:01.963061172 +0200 EET m=+1930.349803613',?);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','78077d6b-e7fe-401f-9a97-5c08cef36f15',datetime(1762810681, 'unixepoch'));
delete from comments where id=='78077d6b-e7fe-401f-9a97-5c08cef36f15' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
DELETE FROM sessions WHERE cookie = 'fedf7f58-ddfd-44ba-ba1c-87c04effdc4d';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','728b32b2-e06e-47cf-a812-b70032220b4a','2025-11-11 15:28:37.281220272 +0000 UTC m=+19.297457350','2025-11-11 15:58:37.281220272 +0000 UTC m=+1819.297457350','2025-11-11 16:28:37.281220272 +0000 UTC m=+3619.297457350');
update posts set title='cgnsh',content='hello ', created_at=1762874925 where id=='577937a5-b834-4c13-93a5-c4156f5d402a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='577937a5-b834-4c13-93a5-c4156f5d402a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','577937a5-b834-4c13-93a5-c4156f5d402a',datetime(1762874925, 'unixepoch'));
update posts set title='cgnsh',content='hello ',image='/postimages/boat.png', created_at=1762874964 where id=='577937a5-b834-4c13-93a5-c4156f5d402a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='577937a5-b834-4c13-93a5-c4156f5d402a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','577937a5-b834-4c13-93a5-c4156f5d402a',datetime(1762874964, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('77a623fc-81c6-40a3-8000-ba05b44be67c','hello','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','577937a5-b834-4c13-93a5-c4156f5d402a','2025-11-11 15:29:39.20261591 +0000 UTC m=+81.218852989');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','77a623fc-81c6-40a3-8000-ba05b44be67c',datetime(1762874979, 'unixepoch'));
update comments set content='hello there', created_at=1762874988 where id=='77a623fc-81c6-40a3-8000-ba05b44be67c' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','77a623fc-81c6-40a3-8000-ba05b44be67c',datetime(1762874988, 'unixepoch'));
delete from posts where id=='577937a5-b834-4c13-93a5-c4156f5d402a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','',true,false);
insert into comments(id,content,user_uuid,post_id,created_at) values('a54015f0-bdc5-4374-8bd3-24ff5ef9939b','hello hello there','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d','2025-11-11 15:38:16.379217121 +0000 UTC m=+598.395454198');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','a54015f0-bdc5-4374-8bd3-24ff5ef9939b',datetime(1762875496, 'unixepoch'));
update comments set content=' hello there', created_at=1762875504 where id=='a54015f0-bdc5-4374-8bd3-24ff5ef9939b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','a54015f0-bdc5-4374-8bd3-24ff5ef9939b',datetime(1762875504, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('df78856f-bb39-46a9-88ce-8230edf680f9','','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d','2025-11-11 15:41:54.693535619 +0000 UTC m=+816.709772697');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','df78856f-bb39-46a9-88ce-8230edf680f9',datetime(1762875714, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('0c203671-9d2a-44f7-ba26-7d73554f9276','','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d','2025-11-11 15:42:16.885506724 +0000 UTC m=+838.901743803');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','0c203671-9d2a-44f7-ba26-7d73554f9276',datetime(1762875736, 'unixepoch'));
delete from comments where id=='0c203671-9d2a-44f7-ba26-7d73554f9276' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from comments where id=='df78856f-bb39-46a9-88ce-8230edf680f9' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
DELETE FROM sessions WHERE cookie = '728b32b2-e06e-47cf-a812-b70032220b4a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','309acdcc-0098-4564-9bed-5f0a22617788','2025-11-11 15:44:18.854829384 +0000 UTC m=+960.871066463','2025-11-11 16:14:18.854829384 +0000 UTC m=+2760.871066463','2025-11-11 16:28:37.281220272 +0000 UTC');
insert into comments(id,content,user_uuid,post_id,created_at) values('8fb36ea0-fd11-4569-95c2-adcef70ee76d','hello there how are you'4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'','2a959f77-e3d7-4933-bc9e-79a95f39b916','2025-11-11 15:44:31.237661254 +0000 UTC m=+973.253898332',?);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762875871, 'unixepoch'));
update comments set content='is it working1762875888', created_at='8fb36ea0-fd11-4569-95c2-adcef70ee76d' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762875888, 'unixepoch'));
update comments set content='is it working1762875901', created_at='8fb36ea0-fd11-4569-95c2-adcef70ee76d' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762875901, 'unixepoch'));
update comments set content='is it working1762875909 wtf'8fb36ea0-fd11-4569-95c2-adcef70ee76d''4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'??', created_at=? where id==? and user_uuid==?
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762875909, 'unixepoch'));
update comments set content='lets see', created_at=1762875981 where id=='8fb36ea0-fd11-4569-95c2-adcef70ee76d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762875981, 'unixepoch'));
update comments set content=' hello there you', created_at=1762876185 where id=='a54015f0-bdc5-4374-8bd3-24ff5ef9939b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','a54015f0-bdc5-4374-8bd3-24ff5ef9939b',datetime(1762876185, 'unixepoch'));
update comments set content='lets see what happens', created_at=1762876373 where id=='8fb36ea0-fd11-4569-95c2-adcef70ee76d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762876373, 'unixepoch'));
update comments set content='lets see what happens', created_at=1762876744 where id=='8fb36ea0-fd11-4569-95c2-adcef70ee76d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762876744, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '309acdcc-0098-4564-9bed-5f0a22617788';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','b8998f02-2e50-4b5b-9e72-0e60ea53fd50','2025-11-11 15:59:55.594246887 +0000 UTC m=+1897.610483971','2025-11-11 16:29:55.594246887 +0000 UTC m=+3697.610483971','2025-11-11 16:28:37.281220272 +0000 UTC');
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','8fb36ea0-fd11-4569-95c2-adcef70ee76d',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762876801, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762876802, 'unixepoch'));
delete from reactions where post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916',false,true);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762876803, 'unixepoch'));
delete from reactions where comment_id=='8fb36ea0-fd11-4569-95c2-adcef70ee76d' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='8fb36ea0-fd11-4569-95c2-adcef70ee76d'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','8fb36ea0-fd11-4569-95c2-adcef70ee76d',false,true);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762876804, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('756e050a-7c7c-4deb-aad3-081d64d1909b','hello','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916','2025-11-11 16:00:09.501557728 +0000 UTC m=+1911.517794805');
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','756e050a-7c7c-4deb-aad3-081d64d1909b',datetime(1762876809, 'unixepoch'));
update comments set content='hello there
', created_at=1762876816 where id=='756e050a-7c7c-4deb-aad3-081d64d1909b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','756e050a-7c7c-4deb-aad3-081d64d1909b',datetime(1762876816, 'unixepoch'));
update comments set content='but here i can actually edit the post1762876878', created_at='a54015f0-bdc5-4374-8bd3-24ff5ef9939b' where id=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and user_uuid==?
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','a54015f0-bdc5-4374-8bd3-24ff5ef9939b',datetime(1762876878, 'unixepoch'));
update comments set content='lets change that 
', created_at=1762876948 where id=='756e050a-7c7c-4deb-aad3-081d64d1909b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','756e050a-7c7c-4deb-aad3-081d64d1909b',datetime(1762876948, 'unixepoch'));
delete from reactions where post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762877063, 'unixepoch'));
delete from reactions where post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916',false,true);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762877065, 'unixepoch'));
delete from reactions where post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762877066, 'unixepoch'));
delete from reactions where post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916'
update comments set content='lets see', created_at=1762877075 where id=='8fb36ea0-fd11-4569-95c2-adcef70ee76d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','8fb36ea0-fd11-4569-95c2-adcef70ee76d',datetime(1762877075, 'unixepoch'));
delete from comments where id=='8fb36ea0-fd11-4569-95c2-adcef70ee76d' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
update notifications set seen=true where id=='1' 
DELETE FROM sessions WHERE cookie = 'b8998f02-2e50-4b5b-9e72-0e60ea53fd50';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','453c2525-472a-4083-acc7-f91701581cea','2025-11-12 15:01:34.611785283 +0000 UTC m=+115.007327666','2025-11-12 15:31:34.611785283 +0000 UTC m=+1915.007327666','2025-11-12 16:01:34.611785283 +0000 UTC m=+3715.007327666');
update comments set content='lets change that to something else
', created_at=1762959710 where id=='756e050a-7c7c-4deb-aad3-081d64d1909b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','756e050a-7c7c-4deb-aad3-081d64d1909b',datetime(1762959710, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('74f04552-a95e-46ae-9c36-c0f3d1541f8f','helo there','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916','2025-11-12 15:01:56.793618316 +0000 UTC m=+137.189160698');
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','74f04552-a95e-46ae-9c36-c0f3d1541f8f',datetime(1762959716, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','756e050a-7c7c-4deb-aad3-081d64d1909b',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','756e050a-7c7c-4deb-aad3-081d64d1909b',datetime(1762959718, 'unixepoch'));
delete from reactions where comment_id=='756e050a-7c7c-4deb-aad3-081d64d1909b' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='756e050a-7c7c-4deb-aad3-081d64d1909b'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','756e050a-7c7c-4deb-aad3-081d64d1909b',false,true);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','756e050a-7c7c-4deb-aad3-081d64d1909b',datetime(1762959719, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','74f04552-a95e-46ae-9c36-c0f3d1541f8f',false,true);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','74f04552-a95e-46ae-9c36-c0f3d1541f8f',datetime(1762959719, 'unixepoch'));
delete from reactions where comment_id=='74f04552-a95e-46ae-9c36-c0f3d1541f8f' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='74f04552-a95e-46ae-9c36-c0f3d1541f8f'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','74f04552-a95e-46ae-9c36-c0f3d1541f8f',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','74f04552-a95e-46ae-9c36-c0f3d1541f8f',datetime(1762959720, 'unixepoch'));
update notifications set seen=true where id=='4' 
DELETE FROM sessions WHERE cookie = '453c2525-472a-4083-acc7-f91701581cea';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','fb76e7ef-0b9c-4afc-8e27-f191bdff51b1','2025-11-12 15:24:33.639382496 +0000 UTC m=+1494.034924878','2025-11-12 15:54:33.639382496 +0000 UTC m=+3294.034924878','2025-11-12 16:01:34.611785283 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'fb76e7ef-0b9c-4afc-8e27-f191bdff51b1';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','ab987d5c-39e0-493d-9712-8675cd1f69a5','2025-11-12 15:40:38.420565999 +0000 UTC m=+2458.816108375','2025-11-12 16:10:38.420565999 +0000 UTC m=+4258.816108375','2025-11-12 16:01:34.611785283 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'ab987d5c-39e0-493d-9712-8675cd1f69a5';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','f7f86859-63a2-453a-bb3e-862333cea333','2025-11-12 15:56:52.785029243 +0000 UTC m=+3433.180571622','2025-11-12 16:26:52.785029243 +0000 UTC m=+5233.180571622','2025-11-12 16:01:34.611785283 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'f7f86859-63a2-453a-bb3e-862333cea333';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','880b765b-9a9b-4997-9046-81bef372f72d','2025-11-12 16:30:01.186808927 +0000 UTC m=+5421.582351310','2025-11-12 17:00:01.186808927 +0000 UTC m=+7221.582351310','2025-11-12 17:30:01.186808927 +0000 UTC m=+9021.582351310');
delete from reactions where post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d'
update comments set content='o something else', created_at=1762965807 where id=='a54015f0-bdc5-4374-8bd3-24ff5ef9939b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted comment','a54015f0-bdc5-4374-8bd3-24ff5ef9939b',datetime(1762965807, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '880b765b-9a9b-4997-9046-81bef372f72d';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','65b2569d-bf4a-48a3-ada6-88b95432d20a','2025-11-12 16:50:12.963717218 +0000 UTC m=+6633.359259600','2025-11-12 17:20:12.963717218 +0000 UTC m=+8433.359259600','2025-11-12 17:30:01.186808927 +0000 UTC');
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762966556, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('2b7b9318-27a9-4053-affc-37790529f3aa','ghewth','sthjswfrth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762966597, 'unixepoch'));
insert into post_categories (post_id,category_id) values('2b7b9318-27a9-4053-affc-37790529f3aa',1);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762966597, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762966618, 'unixepoch'));
delete from reactions where post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='c78f944a-9882-4a60-8431-c20d7ff1550d'
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
DELETE FROM sessions WHERE cookie = '65b2569d-bf4a-48a3-ada6-88b95432d20a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','21849653-582f-4f65-a1f6-95614e0ef5a4','2025-11-12 17:05:59.141173251 +0000 UTC m=+269.184024860','2025-11-12 17:35:59.141173251 +0000 UTC m=+2069.184024860','2025-11-12 17:30:01.186808927 +0000 UTC');
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762967164, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762967383, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762967996, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '21849653-582f-4f65-a1f6-95614e0ef5a4';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','fe0a1973-0910-426a-b331-e089518e57b0','2025-11-12 17:21:17.001288228 +0000 UTC m=+1187.044139843','2025-11-12 17:51:17.001288228 +0000 UTC m=+2987.044139843','2025-11-12 17:30:01.186808927 +0000 UTC');
delete from reactions where post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2a959f77-e3d7-4933-bc9e-79a95f39b916'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916',false,true);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked post','2a959f77-e3d7-4933-bc9e-79a95f39b916',datetime(1762968081, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('c1aa125c-6d69-4887-b07d-6097d6fd4dcb','hello again','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2a959f77-e3d7-4933-bc9e-79a95f39b916','2025-11-12 17:27:36.823739177 +0000 UTC m=+1566.866590785');
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on your post','2a959f77-e3d7-4933-bc9e-79a95f39b916',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','c1aa125c-6d69-4887-b07d-6097d6fd4dcb',datetime(1762968456, 'unixepoch'));
delete from reactions where comment_id=='756e050a-7c7c-4deb-aad3-081d64d1909b' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='756e050a-7c7c-4deb-aad3-081d64d1909b'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','756e050a-7c7c-4deb-aad3-081d64d1909b',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','756e050a-7c7c-4deb-aad3-081d64d1909b',datetime(1762968503, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'fe0a1973-0910-426a-b331-e089518e57b0';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','ac402bab-e9c1-4b2c-8255-e8e76d6227fc','2025-11-12 17:30:16.744207764 +0000 UTC m=+1726.787059376','2025-11-12 18:00:16.744207764 +0000 UTC m=+3526.787059376','2025-11-12 18:30:16.744207764 +0000 UTC m=+5326.787059376');
delete from comments where id=='c1aa125c-6d69-4887-b07d-6097d6fd4dcb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
DELETE FROM sessions WHERE cookie = 'ac402bab-e9c1-4b2c-8255-e8e76d6227fc';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2691d631-9013-4658-820a-e0a55ceb5e14','2025-11-12 17:54:07.016650631 +0000 UTC m=+3157.059502247','2025-11-12 18:24:07.016650631 +0000 UTC m=+4957.059502247','2025-11-12 18:30:16.744207764 +0000 UTC');
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762970166, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762970170, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762970171, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked post','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762970172, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1762970190, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('2278f866-e62e-499b-8d15-3034067850e9','hello there','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa','2025-11-12 17:59:30.337012705 +0000 UTC m=+186.512299852');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented','2278f866-e62e-499b-8d15-3034067850e9',datetime(1762970370, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '2691d631-9013-4658-820a-e0a55ceb5e14';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','f262ad41-0c39-4711-9674-105f3155b885','2025-11-13 14:30:03.349844491 +0000 UTC m=+97.608255665','2025-11-13 15:00:03.349844491 +0000 UTC m=+1897.608255665','2025-11-13 15:30:03.349844491 +0000 UTC m=+3697.608255665');
DELETE FROM sessions WHERE cookie = 'f262ad41-0c39-4711-9674-105f3155b885';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','83ac9d6f-d1a4-42c8-8eb0-66803bb187cb','2025-11-13 14:49:07.601783456 +0000 UTC m=+1062.543651824','2025-11-13 15:19:07.601783456 +0000 UTC m=+2862.543651824','2025-11-13 15:30:03.349844491 +0000 UTC');
DELETE FROM sessions WHERE cookie = '83ac9d6f-d1a4-42c8-8eb0-66803bb187cb';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','045adc49-45c2-4127-a430-954dd2cf1aef','2025-11-13 14:56:06.499216568 +0000 UTC m=+1481.441084928','2025-11-13 15:26:06.499216568 +0000 UTC m=+3281.441084928','2025-11-13 15:56:06.499216568 +0000 UTC m=+5081.441084928');
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763045952, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763045954, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763045972, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763045974, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked post' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763045975, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046125, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046130, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046131, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046132, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046133, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046134, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046134, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046135, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046136, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046137, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046138, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046139, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046140, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046142, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046143, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046145, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046146, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046195, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046196, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046197, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046198, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046198, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046200, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046201, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046202, 'unixepoch'));
delete from reactions where post_id=='2b7b9318-27a9-4053-affc-37790529f3aa' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked' and post_id=='2b7b9318-27a9-4053-affc-37790529f3aa'
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa',true,false);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2b7b9318-27a9-4053-affc-37790529f3aa',datetime(1763046249, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2278f866-e62e-499b-8d15-3034067850e9',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked','2278f866-e62e-499b-8d15-3034067850e9',datetime(1763046255, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '045adc49-45c2-4127-a430-954dd2cf1aef';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','53b4c419-6562-4f51-9d00-f78fd25d8dc9','2025-11-13 15:18:44.091119622 +0000 UTC m=+423.760698255','2025-11-13 15:48:44.091119622 +0000 UTC m=+2223.760698255','2025-11-13 16:18:44.091119622 +0000 UTC m=+4023.760698255');
insert into comments(id,content,user_uuid,post_id,created_at) values('4c46bc84-13b7-4af0-9a01-65b5b7213b23','hey there','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c78f944a-9882-4a60-8431-c20d7ff1550d','2025-11-13 15:19:47.464363433 +0000 UTC m=+487.133942067');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented','4c46bc84-13b7-4af0-9a01-65b5b7213b23',datetime(1763047187, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '53b4c419-6562-4f51-9d00-f78fd25d8dc9';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','d3446268-ab7f-46bd-a250-50f9349dd463','2025-11-13 15:20:40.235550186 +0000 UTC m=+19.932288618','2025-11-13 15:21:40.235550186 +0000 UTC m=+79.932288618','2025-11-13 16:20:40.235550186 +0000 UTC m=+3619.932288618');
DELETE FROM sessions WHERE cookie = 'd3446268-ab7f-46bd-a250-50f9349dd463';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','0287556d-6b69-4351-ac98-5509fa9ad07a','2025-11-13 15:21:16.012295894 +0000 UTC m=+55.709034321','2025-11-13 15:22:16.012295894 +0000 UTC m=+115.709034321','2025-11-13 16:20:40.235550186 +0000 UTC');
DELETE FROM sessions WHERE cookie = '0287556d-6b69-4351-ac98-5509fa9ad07a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','139c9d90-d50f-4f51-8bbd-2407ca4a2822','2025-11-13 15:22:19.834808822 +0000 UTC m=+119.531547252','2025-11-13 15:23:19.834808822 +0000 UTC m=+179.531547252','2025-11-13 16:20:40.235550186 +0000 UTC');
DELETE FROM sessions WHERE cookie = '139c9d90-d50f-4f51-8bbd-2407ca4a2822';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','fb7f2362-c922-426d-ad20-b710100928d7','2025-11-13 15:24:25.411650228 +0000 UTC m=+245.108388659','2025-11-13 15:25:25.411650228 +0000 UTC m=+305.108388659','2025-11-13 16:20:40.235550186 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'fb7f2362-c922-426d-ad20-b710100928d7';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','9e3d22c9-7e4e-4758-bd57-23bcdfd37a7a','2025-11-13 15:25:17.667219215 +0000 UTC m=+297.363957646','2025-11-13 15:26:17.667219215 +0000 UTC m=+357.363957646','2025-11-13 16:20:40.235550186 +0000 UTC');
DELETE FROM sessions WHERE cookie = '9e3d22c9-7e4e-4758-bd57-23bcdfd37a7a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','fe6004c3-67ab-497f-9b45-dc30d92b45c9','2025-11-13 15:25:54.939228422 +0000 UTC m=+334.635966848','2025-11-13 15:26:54.939228422 +0000 UTC m=+394.635966848','2025-11-13 16:20:40.235550186 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'fe6004c3-67ab-497f-9b45-dc30d92b45c9';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','10297174-e684-4e4a-a985-dcbc584912b8','2025-11-13 15:26:27.282339374 +0000 UTC m=+366.979077800','2025-11-13 15:27:27.282339374 +0000 UTC m=+426.979077800','2025-11-13 16:20:40.235550186 +0000 UTC');
DELETE FROM sessions WHERE cookie = '10297174-e684-4e4a-a985-dcbc584912b8';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c42ccf26-ce20-40c9-b65d-e5781e2760c8','2025-11-13 15:27:09.247575219 +0000 UTC m=+408.944313649','2025-11-13 15:28:09.247575219 +0000 UTC m=+468.944313649','2025-11-13 16:20:40.235550186 +0000 UTC');
DELETE FROM sessions WHERE cookie = 'c42ccf26-ce20-40c9-b65d-e5781e2760c8';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c24cfe68-338b-42d0-bc0d-b593510edea9','2025-11-13 15:31:55.090466395 +0000 UTC m=+13.349589346','2025-11-13 16:01:55.090466395 +0000 UTC m=+1813.349589346','2025-11-13 16:31:55.090466395 +0000 UTC m=+3613.349589346');
DELETE FROM sessions WHERE cookie = 'c24cfe68-338b-42d0-bc0d-b593510edea9';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','574c08b8-3c49-4d6d-8079-08ed18dc8c88','2025-11-13 15:42:28.257062617 +0000 UTC m=+646.516185562','2025-11-13 16:12:28.257062617 +0000 UTC m=+2446.516185562','2025-11-13 16:42:28.257062617 +0000 UTC m=+4246.516185562');
insert into comments(id,content,user_uuid,post_id,created_at) values('3bc6a4ef-a50c-41e3-9dc6-00187f50c9a8','','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','2b7b9318-27a9-4053-affc-37790529f3aa','2025-11-13 15:42:34.251406353 +0000 UTC m=+652.510529300');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented','3bc6a4ef-a50c-41e3-9dc6-00187f50c9a8',datetime(1763048554, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('3ec2e31c-b66d-4ebc-8998-5b0a9af18ca6','hello there','this is a new post to checck whether it is appeared in the activity oage','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1763048693, 'unixepoch'));
insert into post_categories (post_id,category_id) values('3ec2e31c-b66d-4ebc-8998-5b0a9af18ca6',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created','3ec2e31c-b66d-4ebc-8998-5b0a9af18ca6',datetime(1763048693, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '574c08b8-3c49-4d6d-8079-08ed18dc8c88';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c320ceb5-3ad3-4d3c-9401-dc4cbef7098f','2025-11-13 16:12:18.25062796 +0000 UTC m=+14.858472149','2025-11-13 16:42:18.25062796 +0000 UTC m=+1814.858472149','2025-11-13 16:42:28.257062617 +0000 UTC');
insert into reactions (user_uuid,post_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','3ec2e31c-b66d-4ebc-8998-5b0a9af18ca6',false,true);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked','3ec2e31c-b66d-4ebc-8998-5b0a9af18ca6',datetime(1763050365, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'c320ceb5-3ad3-4d3c-9401-dc4cbef7098f';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','ca76258c-f5a2-4d26-8736-c3eda6f7f55b','2025-11-13 16:15:47.233688141 +0000 UTC m=+11.392727827','2025-11-13 16:17:47.233688141 +0000 UTC m=+131.392727827','2025-11-13 17:15:47.233688141 +0000 UTC m=+3611.392727827');
DELETE FROM sessions WHERE cookie = 'ca76258c-f5a2-4d26-8736-c3eda6f7f55b';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','36e34d69-5ec7-40d9-adec-52b9d0124865','2025-11-13 16:16:49.168470606 +0000 UTC m=+73.327510297','2025-11-13 16:18:49.168470606 +0000 UTC m=+193.327510297','2025-11-13 17:15:47.233688141 +0000 UTC');
