package com.asule.asulemybatis;

import com.asule.asulemybatis.bean.Users;
import com.asule.asulemybatis.mapper.UsersMapper;
import org.apache.catalina.User;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;

@SpringBootTest  //会加载完整的springboot应用上下文
@RunWith(SpringJUnit4ClassRunner.class)     //指定测试运行的容器，需结合junit来使用
public class Springboot1MybatisTest {

    @Autowired
    private UsersMapper usersMapper;

    @Test
    public void test1() {
        Users users1 = usersMapper.selectByPrimaryKey(41);
        System.out.println(users1);
    }

}
