package com.mini.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.domain.Sort.Direction;
import org.springframework.data.web.PageableDefault;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.mini.entity.Doctor;
import com.mini.model.DocModel;
import com.mini.service.IDocService;
@Controller
public class HospitalOperationController {
	@Autowired
	IDocService service;
	
	@GetMapping("/")
	public String showHomePage() {
		return "welcome";
	}

	@GetMapping("/report")
	public String show(Map<String, List<DocModel>> map) {
		map.put("listModel", service.viewDoc());
		return "show_report";
	}
	@GetMapping("/add")
	public String addEmp(@ModelAttribute("doc") DocModel doc) {
		return "register_doctor";
	}
	@PostMapping("/add")
	public String registerDoc(Map<String, Object> map , @ModelAttribute("doc") DocModel doc ) {
		map.put("resultMsg", service.registerDoc(doc));	
		map.put("listModel", service.viewDoc());
		return "redirect:page_report";
	}
	@GetMapping("/edit")
	public String showEditForm(@ModelAttribute("model") DocModel model ,@RequestParam int id) {
		DocModel showDocId = service.showDocId(id);
		BeanUtils.copyProperties(showDocId,model);
		return "edit_doc";
		
	}
	@PostMapping("/edit")
	public String editDoc(@ModelAttribute("model") DocModel model, RedirectAttributes att) {
		String updateDoc = service.updateDoc(model);
		att.addAttribute("resultMsg", updateDoc);
		return "redirect:page_report";
	} 
	@GetMapping("/delete")
	public String deleteDoc(@RequestParam int id,Map<String, Object> map) {
		String deleteDoc = service.deleteDoc(id);
		map.putIfAbsent("resultMsg", deleteDoc);
		return "redirect:report";
		
	}
	
	@GetMapping("/page_report")
	public String showRepoByPagination(@PageableDefault(page = 0,size = 3,sort ="docName",direction =Sort.Direction.ASC) Pageable pageable
			,Map<String, Object> map
						) {
		Page<DocModel> pages = service.showDocByPagination(pageable);
		map.put("pageData", pages);
		return "show_page_report";
		
	}
}
