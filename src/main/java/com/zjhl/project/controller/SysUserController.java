package com.zjhl.project.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.zjhl.project.entity.SysUser;
import com.zjhl.project.entity.SysUserDept;
import com.zjhl.project.entity.SysUserRole;
import com.zjhl.project.entity.SysDept;
import com.zjhl.project.entity.SysRole;
import com.zjhl.project.service.SysUserService;
import com.zjhl.project.service.SysUserDeptService;
import com.zjhl.project.service.SysUserRoleService;
import com.zjhl.project.service.SysDeptService;
import com.zjhl.project.service.SysRoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/sys/user")
public class SysUserController {

    @Autowired
    private SysUserService sysUserService;

    @Autowired
    private SysUserDeptService sysUserDeptService;

    @Autowired
    private SysUserRoleService sysUserRoleService;

    @Autowired
    private SysDeptService sysDeptService;

    @Autowired
    private SysRoleService sysRoleService;

    /**
     * 根据姓名搜索用户（模糊查询，用于业务员选择）
     */
    @GetMapping("/searchByName")
    public Map<String, Object> searchByName(@RequestParam(required = false) String name) {
        Map<String, Object> result = new HashMap<>();
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }

        QueryWrapper<SysUser> wrapper = new QueryWrapper<>();
        if (name != null && !name.isEmpty()) {
            wrapper.like("real_name", name);
        }
        wrapper.eq("status", 1); // 只查启用状态的用户（sys_user.status：1正常 0禁用）
        wrapper.select("id", "real_name", "phone");
        wrapper.last("LIMIT 50");
        List<SysUser> users = sysUserService.list(wrapper);

        result.put("code", 200);
        result.put("msg", "查询成功");
        result.put("data", users);
        return result;
    }

    /**
     * 用户列表（分页+条件查询）
     */
    @GetMapping("/list")
    public Map<String, Object> list(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "5") Integer pageSize,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String phone,
            @RequestParam(required = false) Integer disabled,
            @RequestParam(required = false) Long deptId) {
        
        Map<String, Object> result = new HashMap<>();
        
        // 未登录则返回未授权
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        
        // 构建查询条件
        QueryWrapper<SysUser> wrapper = new QueryWrapper<>();
        if (username != null && !username.isEmpty()) {
            wrapper.like("username", username);
        }
        if (phone != null && !phone.isEmpty()) {
            wrapper.like("phone", phone);
        }
        if (disabled != null) {
            wrapper.eq("status", disabled);
        }
        
        // 按部门过滤：从中间表查出该部门下的用户ID列表
        if (deptId != null) {
            QueryWrapper<SysUserDept> udWrapper = new QueryWrapper<>();
            udWrapper.eq("dept_id", deptId);
            List<SysUserDept> udList = sysUserDeptService.list(udWrapper);
            List<Long> userIds = udList.stream().map(SysUserDept::getUserId).collect(Collectors.toList());
            if (userIds.isEmpty()) {
                // 该部门下无用户，直接返回空
                result.put("code", 200);
                result.put("msg", "查询成功");
                result.put("total", 0);
                result.put("records", java.util.Collections.emptyList());
                return result;
            }
            wrapper.in("id", userIds);
        }
        
        wrapper.orderByDesc("create_time");
        
        // 分页查询
        Page<SysUser> page = new Page<>(pageNum, pageSize);
        Page<SysUser> resultPage = sysUserService.page(page, wrapper);
        
        result.put("code", 200);
        result.put("msg", "查询成功");
        result.put("total", resultPage.getTotal());
        result.put("records", resultPage.getRecords());
        
        return result;
    }

    /**
     * 新增用户（同时保存部门、角色关联）
     */
    @PostMapping("/add")
    public Map<String, Object> add(@RequestBody Map<String, Object> params) {
        Map<String, Object> result = new HashMap<>();
        
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        
        String username = (String) params.get("username");
        String password = (String) params.get("password");
        String realName = (String) params.get("realName");
        String phone = (String) params.get("phone");
        String sysPosition = params.get("sysPosition") != null ? params.get("sysPosition").toString() : null;
        Integer status = params.get("status") != null ? Integer.parseInt(params.get("status").toString()) : 1;
        Integer isAssess = params.get("isAssess") != null ? Integer.parseInt(params.get("isAssess").toString()) : 1;
        List<Integer> deptIds = params.get("deptIds") != null ? (List<Integer>) params.get("deptIds") : null;
        List<Integer> roleIds = params.get("roleIds") != null ? (List<Integer>) params.get("roleIds") : null;
        
        // 检查用户名是否已存在
        SysUser existUser = sysUserService.getByUsername(username);
        if (existUser != null) {
            result.put("code", 400);
            result.put("msg", "用户名已存在");
            return result;
        }
        
        // 保存用户基本信息
        SysUser sysUser = new SysUser();
        sysUser.setUsername(username);
        sysUser.setPassword(password);
        sysUser.setRealName(realName);
        sysUser.setPhone(phone);
        sysUser.setSysPosition(sysPosition);
        sysUser.setStatus(status);
        sysUser.setIsAssess(isAssess);
        sysUser.setCreateTime(LocalDateTime.now());
        
        boolean success = sysUserService.save(sysUser);
        
        if (success) {
            // 保存用户-部门关联
            if (deptIds != null && !deptIds.isEmpty()) {
                saveUserDepts(sysUser.getId(), deptIds);
            }
            // 保存用户-角色关联
            if (roleIds != null && !roleIds.isEmpty()) {
                saveUserRoles(sysUser.getId(), roleIds);
            }
            result.put("code", 200);
            result.put("msg", "新增成功");
        } else {
            result.put("code", 500);
            result.put("msg", "新增失败");
        }
        return result;
    }

    /**
     * 更新用户（同时更新部门、角色关联）
     */
    @PutMapping("/update")
    public Map<String, Object> update(@RequestBody Map<String, Object> params) {
        Map<String, Object> result = new HashMap<>();
        
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        
        Long id = Long.parseLong(params.get("id").toString());
        String username = (String) params.get("username");
        String password = (String) params.get("password");
        String realName = (String) params.get("realName");
        String phone = (String) params.get("phone");
        String sysPosition = params.get("sysPosition") != null ? params.get("sysPosition").toString() : null;
        Integer status = params.get("status") != null ? Integer.parseInt(params.get("status").toString()) : null;
        Integer isAssess = params.get("isAssess") != null ? Integer.parseInt(params.get("isAssess").toString()) : null;
        List<Integer> deptIds = params.get("deptIds") != null ? (List<Integer>) params.get("deptIds") : null;
        List<Integer> roleIds = params.get("roleIds") != null ? (List<Integer>) params.get("roleIds") : null;
        
        // 检查用户名是否已被其他用户占用
        if (username != null && !username.isEmpty()) {
            SysUser existUser = sysUserService.getByUsername(username);
            if (existUser != null && !existUser.getId().equals(id)) {
                result.put("code", 400);
                result.put("msg", "用户名已存在");
                return result;
            }
        }
        
        SysUser sysUser = new SysUser();
        sysUser.setId(id);
        sysUser.setUsername(username);
        if (password != null && !password.isEmpty()) {
            sysUser.setPassword(password);
        }
        sysUser.setRealName(realName);
        sysUser.setPhone(phone);
        sysUser.setSysPosition(sysPosition);
        if (status != null) {
            sysUser.setStatus(status);
        }
        if (isAssess != null) {
            sysUser.setIsAssess(isAssess);
        }
        
        boolean success = sysUserService.updateById(sysUser);
        if (success) {
            // 先删除旧的部门关联，再保存新的
            QueryWrapper<SysUserDept> delDeptWrapper = new QueryWrapper<>();
            delDeptWrapper.eq("user_id", id);
            sysUserDeptService.remove(delDeptWrapper);
            if (deptIds != null && !deptIds.isEmpty()) {
                saveUserDepts(id, deptIds);
            }
            
            // 先删除旧的角色关联，再保存新的
            QueryWrapper<SysUserRole> delRoleWrapper = new QueryWrapper<>();
            delRoleWrapper.eq("user_id", id);
            sysUserRoleService.remove(delRoleWrapper);
            if (roleIds != null && !roleIds.isEmpty()) {
                saveUserRoles(id, roleIds);
            }
        }
        
        result.put("code", success ? 200 : 500);
        result.put("msg", success ? "更新成功" : "更新失败");
        return result;
    }

    /**
     * 删除用户
     */
    @DeleteMapping("/delete/{id}")
    public Map<String, Object> delete(@PathVariable Long id) {
        Map<String, Object> result = new HashMap<>();
        
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        
        // 删除用户-部门关联
        QueryWrapper<SysUserDept> delDeptWrapper = new QueryWrapper<>();
        delDeptWrapper.eq("user_id", id);
        sysUserDeptService.remove(delDeptWrapper);
        
        // 删除用户-角色关联
        QueryWrapper<SysUserRole> delRoleWrapper = new QueryWrapper<>();
        delRoleWrapper.eq("user_id", id);
        sysUserRoleService.remove(delRoleWrapper);
        
        boolean success = sysUserService.removeById(id);
        
        if (success) {
            result.put("code", 200);
            result.put("msg", "删除成功");
        } else {
            result.put("code", 500);
            result.put("msg", "删除失败");
        }
        return result;
    }

    /**
     * 获取当前登录用户信息
     */
    @GetMapping("/current")
    public Map<String, Object> getCurrentUser() {
        Map<String, Object> result = new HashMap<>();
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        Long userId = StpUtil.getLoginIdAsLong();
        SysUser user = sysUserService.getById(userId);
        if (user == null) {
            result.put("code", 404);
            result.put("msg", "用户不存在");
            return result;
        }
        Map<String, Object> data = new HashMap<>();
        data.put("id", user.getId());
        data.put("username", user.getUsername());
        data.put("realName", user.getRealName());
        data.put("phone", user.getPhone());
        data.put("sysPosition", user.getSysPosition());
        data.put("status", user.getStatus());
        data.put("createTime", user.getCreateTime());

        // 查询所属部门名称列表
        QueryWrapper<SysUserDept> deptWrapper = new QueryWrapper<>();
        deptWrapper.eq("user_id", userId);
        List<SysUserDept> userDeptList = sysUserDeptService.list(deptWrapper);
        List<String> deptNames = userDeptList.stream()
                .map(SysUserDept::getDeptId)
                .map((Long deptId) -> {
                    SysDept dept = sysDeptService.getById(deptId);
                    return dept != null ? dept.getDeptName() : null;
                })
                .filter(name -> name != null && !name.isEmpty())
                .collect(Collectors.toList());
        data.put("deptNames", deptNames);

        // 查询所属角色名称列表
        QueryWrapper<SysUserRole> roleWrapper = new QueryWrapper<>();
        roleWrapper.eq("user_id", userId);
        List<SysUserRole> userRoleList = sysUserRoleService.list(roleWrapper);
        List<String> roleNames = userRoleList.stream()
                .map(SysUserRole::getRoleId)
                .map((Long roleId) -> {
                    SysRole role = sysRoleService.getById(roleId);
                    return role != null ? role.getRoleName() : null;
                })
                .filter(name -> name != null && !name.isEmpty())
                .collect(Collectors.toList());
        data.put("roleNames", roleNames);

        result.put("code", 200);
        result.put("msg", "查询成功");
        result.put("data", data);
        return result;
    }

    /**
     * 修改当前登录用户密码
     */
    @PostMapping("/changePassword")
    public Map<String, Object> changePassword(@RequestBody Map<String, Object> params) {
        Map<String, Object> result = new HashMap<>();
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }

        String oldPassword = (String) params.get("oldPassword");
        String newPassword = (String) params.get("newPassword");
        String confirmPassword = (String) params.get("confirmPassword");

        if (oldPassword == null || oldPassword.isEmpty()) {
            result.put("code", 400);
            result.put("msg", "旧密码不能为空");
            return result;
        }
        if (newPassword == null || newPassword.isEmpty()) {
            result.put("code", 400);
            result.put("msg", "新密码不能为空");
            return result;
        }
        if (!newPassword.equals(confirmPassword)) {
            result.put("code", 400);
            result.put("msg", "两次输入的新密码不一致");
            return result;
        }
        if (newPassword.length() < 6) {
            result.put("code", 400);
            result.put("msg", "新密码长度不能少于6位");
            return result;
        }

        Long userId = StpUtil.getLoginIdAsLong();
        SysUser user = sysUserService.getById(userId);
        if (user == null) {
            result.put("code", 404);
            result.put("msg", "用户不存在");
            return result;
        }

        // 项目当前采用明文存储密码
        if (!oldPassword.equals(user.getPassword())) {
            result.put("code", 400);
            result.put("msg", "旧密码错误");
            return result;
        }

        SysUser updateUser = new SysUser();
        updateUser.setId(userId);
        updateUser.setPassword(newPassword);
        boolean success = sysUserService.updateById(updateUser);
        if (success) {
            result.put("code", 200);
            result.put("msg", "密码修改成功");
        } else {
            result.put("code", 500);
            result.put("msg", "密码修改失败");
        }
        return result;
    }

    /**
     * 修改当前登录用户手机号（校验格式、两次输入一致、全系统唯一）
     */
    @PostMapping("/changePhone")
    public Map<String, Object> changePhone(@RequestBody Map<String, Object> params) {
        Map<String, Object> result = new HashMap<>();
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }

        String newPhone = params.get("newPhone") != null ? params.get("newPhone").toString().trim() : "";
        String confirmPhone = params.get("confirmPhone") != null ? params.get("confirmPhone").toString().trim() : "";

        if (newPhone.isEmpty()) {
            result.put("code", 400);
            result.put("msg", "新手机号不能为空");
            return result;
        }
        if (!newPhone.matches("^1\\d{10}$")) {
            result.put("code", 400);
            result.put("msg", "手机号格式不正确，请输入11位数字手机号");
            return result;
        }
        if (!newPhone.equals(confirmPhone)) {
            result.put("code", 400);
            result.put("msg", "两次输入的新手机号不一致");
            return result;
        }

        Long userId = StpUtil.getLoginIdAsLong();
        SysUser user = sysUserService.getById(userId);
        if (user == null) {
            result.put("code", 404);
            result.put("msg", "用户不存在");
            return result;
        }

        // 手机号唯一性校验：其他用户不得占用该手机号
        QueryWrapper<SysUser> wrapper = new QueryWrapper<>();
        wrapper.eq("phone", newPhone);
        wrapper.ne("id", userId);
        Long count = sysUserService.count(wrapper);
        if (count > 0) {
            result.put("code", 400);
            result.put("msg", "该手机号已被其他用户使用");
            return result;
        }

        SysUser updateUser = new SysUser();
        updateUser.setId(userId);
        updateUser.setPhone(newPhone);
        boolean success = sysUserService.updateById(updateUser);
        if (success) {
            user.setPhone(newPhone);
            result.put("code", 200);
            result.put("msg", "手机号修改成功");
        } else {
            result.put("code", 500);
            result.put("msg", "手机号修改失败");
        }
        return result;
    }

    /**
     * 根据ID获取用户详情
     */
    @GetMapping("/get/{id}")
    public Map<String, Object> get(@PathVariable Long id) {
        Map<String, Object> result = new HashMap<>();
        
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        
        SysUser user = sysUserService.getById(id);
        if (user != null) {
            result.put("code", 200);
            result.put("msg", "查询成功");
            result.put("data", user);
        } else {
            result.put("code", 404);
            result.put("msg", "用户不存在");
        }
        return result;
    }

    /**
     * 获取用户已分配的部门ID列表
     */
    @GetMapping("/depts/{userId}")
    public Map<String, Object> getUserDepts(@PathVariable Long userId) {
        Map<String, Object> result = new HashMap<>();
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        QueryWrapper<SysUserDept> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId);
        List<SysUserDept> list = sysUserDeptService.list(wrapper);
        List<Long> deptIds = list.stream().map(SysUserDept::getDeptId).collect(Collectors.toList());
        result.put("code", 200);
        result.put("msg", "查询成功");
        result.put("data", deptIds);
        return result;
    }

    /**
     * 获取用户已分配的角色ID列表
     */
    @GetMapping("/roles/{userId}")
    public Map<String, Object> getUserRoles(@PathVariable Long userId) {
        Map<String, Object> result = new HashMap<>();
        if (!StpUtil.isLogin()) {
            result.put("code", 401);
            result.put("msg", "未登录");
            return result;
        }
        QueryWrapper<SysUserRole> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId);
        List<SysUserRole> list = sysUserRoleService.list(wrapper);
        List<Long> roleIds = list.stream().map(SysUserRole::getRoleId).collect(Collectors.toList());
        result.put("code", 200);
        result.put("msg", "查询成功");
        result.put("data", roleIds);
        return result;
    }

    /**
     * 保存用户-部门关联
     */
    private void saveUserDepts(Long userId, List<Integer> deptIds) {
        for (Integer deptId : deptIds) {
            SysUserDept ud = new SysUserDept();
            ud.setUserId(userId);
            ud.setDeptId(Long.valueOf(deptId));
            ud.setCreateTime(LocalDateTime.now());
            sysUserDeptService.save(ud);
        }
    }

    /**
     * 保存用户-角色关联
     */
    private void saveUserRoles(Long userId, List<Integer> roleIds) {
        for (Integer roleId : roleIds) {
            SysUserRole ur = new SysUserRole();
            ur.setUserId(userId);
            ur.setRoleId(Long.valueOf(roleId));
            ur.setCreateTime(LocalDateTime.now());
            sysUserRoleService.save(ur);
        }
    }
}
