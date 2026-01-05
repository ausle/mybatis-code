CREATE TABLE `user` (
    `id` int(11) NOT NULL auto_increment,
    `username` varchar(32) NOT NULL COMMENT '用户名称',
    `birthday` datetime default NULL COMMENT '生日',
    `sex` char(1) default NULL COMMENT '性别',
    `address` varchar(256) default NULL COMMENT '地址',
    PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


insert  into `user`(`id`,`username`,`birthday`,`sex`,`address`) values
(41,'老王1','2018-02-27 17:47:08','男','北京西城'),(42,'老王2','2018-03-02 15:09:37','女','北京朝阳'),
(43,'老王3','2018-03-04 11:34:34','女','北京海淀'),(44,'老王4','2018-03-04 12:04:06','男','北京房山'),
(45,'老王5','2018-03-07 17:37:26','男','北京东城'),(46,'老王6','2018-03-08 11:44:00','女','北京顺义');


CREATE TABLE `order` (
    `id` int(11) NOT NULL auto_increment,
    `user_id` int(11) NOT NULL COMMENT '下单用户id',
    `number` varchar(32) NOT NULL COMMENT '订单号',
    `createtime` datetime NOT NULL COMMENT '创建订单时间',
    `note` varchar(100) COMMENT '备注',
    PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE `orderdetail` (
    `id` int(11) NOT NULL auto_increment,
    `orders_id` int(11) NOT NULL COMMENT '订单id',
    `items_id` int(11) NOT NULL COMMENT '商品id',
    `items_num` int(11)  COMMENT '商品购买数量',
    PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `items` (
    `id` int(11) NOT NULL auto_increment,
    `name` varchar(32) NOT NULL COMMENT '商品名称',
    `price` float NOT NULL COMMENT '商品价格',
    `detail` text NOT NULL COMMENT '商品描述',
    `pic` varchar(512) NOT NULL COMMENT '商品图片',
    `createtime` datetime NOT NULL COMMENT '生产日期',
    PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;