package com.dana.live.security.services;

import com.dana.live.entity.User;
import com.dana.live.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    @Autowired
    private UserMapper userMapper;

    @Override
    @Transactional
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        User user = userMapper.selectById(Long.parseLong(username));
        if (user == null) {
            throw new UsernameNotFoundException(String.format("User with id=%s was not found", username));
        }
        return UserDetailsImpl.build(user);
    }
}