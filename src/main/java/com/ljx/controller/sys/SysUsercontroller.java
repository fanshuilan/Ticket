package com.ljx.controller.sys;

import java.io.File;
import java.io.IOException;
import java.util.*;

import com.github.pagehelper.PageInfo;
import com.ljx.entity.TUserinfo;
import com.ljx.service.TUserinfoService;
import com.ljx.utils.BCPassward;
import com.ljx.utils.DateUtils;
import com.ljx.utils.Page;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;

@Controller
@RequestMapping("/sysUser")
public class SysUsercontroller {
    @Autowired
    private TUserinfoService tUserinfoService;

    @RequestMapping("/findall")
    public String findall(Integer page, Integer pageSize, ModelMap modelMap) {
        List<TUserinfo> findall = tUserinfoService.findall(page, pageSize);
        Integer count = tUserinfoService.count();
        PageInfo<TUserinfo> pageInfo = new PageInfo<>(findall);
        Page page1 = new Page(pageSize, page, count);
        modelMap.addAttribute("users", pageInfo);
        modelMap.addAttribute("pages", page1);
        return "sysUser";
    }

    // 新增后台首页方法，直接调用 findall 并返回 sysUser 视图
    @RequestMapping("/sysmain")
    public String sysmain(Integer page, Integer pageSize, ModelMap modelMap) {
        return findall(page, pageSize, modelMap);
    }

    @RequestMapping("/add")
    public String add(HttpServletRequest request, MultipartFile photo, TUserinfo tUserinfo) throws IOException {
        String path = request.getSession().getServletContext().getRealPath("/");
        System.out.println(path);
        path = path + "/static/image";
        String filename = photo.getOriginalFilename();
        String movieP = "/static/image/" + filename;
        tUserinfo.setUserphoto(movieP);
        tUserinfo.setRegtime(DateUtils.getDate(new Date()));
        tUserinfo.setPassword(BCPassward.setPassword(tUserinfo.getPassword()));

        tUserinfoService.insert(tUserinfo);
        photo.transferTo(new File(path, filename));
        return "redirect:/sysUser/findall?page=1&pageSize=5";
    }

    @RequestMapping("/delete")
    public String delete(String name) {
        tUserinfoService.deleteById(name);
        return "redirect:/sysUser/findall?page=1&pageSize=5";
    }

    @RequestMapping("/toedit")
    public String toedit(String name, ModelMap modelMap) {
        TUserinfo userByname = tUserinfoService.findUserByname(name);
        modelMap.addAttribute("user", userByname);
        return "sysUser_edit";
    }

    @RequestMapping("/edit")
    public String edit(HttpServletRequest request, MultipartFile photo, TUserinfo tUserinfo) throws IOException {
        String path = request.getSession().getServletContext().getRealPath("/");
        path = path + "/static/image";
        String filename = photo.getOriginalFilename();
        if (filename != null && !filename.isEmpty()) {
            System.out.println(filename);
            String movieP = "/static/image/" + filename;
            photo.transferTo(new File(path, filename));
            tUserinfo.setUserphoto(movieP);
        }

        tUserinfo.setRegtime(DateUtils.getDate(new Date()));
        tUserinfoService.update(tUserinfo);

        return "redirect:/sysUser/findall?page=1&pageSize=5";
    }
}