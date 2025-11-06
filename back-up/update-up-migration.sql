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
