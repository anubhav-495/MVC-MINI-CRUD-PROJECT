package com.mini.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.mini.customEx.DocNotFoundException;
import com.mini.customEx.NegativeFeeFoundException;
import com.mini.entity.Doctor;
import com.mini.model.DocModel;
import com.mini.repositry.IDocRepo;

@Service
public class DocServiceImpl implements IDocService {

	@Autowired
	IDocRepo repo;

	@Override
	public String registerDoc(DocModel model) {
		// TODO Auto-generated method stub
		Doctor entity = new Doctor();
		BeanUtils.copyProperties(model, entity);
		entity.setCreatedBy(System.getProperty("user name"));

		return (repo.save(entity) != null ? "Data added" : "Data not added!!");
	}

	@Override
	public List<DocModel> viewDoc() {
		// TODO Auto-generated method stub
		List<Doctor> entity = repo.findAll();
		List<DocModel> modelList = new ArrayList<>();
		entity.forEach(c -> {
			DocModel Module = new DocModel();
			BeanUtils.copyProperties(c, Module);
			if (Module.getFee() < 500.0) {
				Module.setDiscount(10.0);
			} else {
				Module.setDiscount(20.0);
			}
			Module.setNetSalary(Module.getFee() - (Module.getFee() * Module.getDiscount() / 100f));
			modelList.add(Module);
		});
		return modelList;
	}

	@Override
	public DocModel showDocId(int id) {
		// TODO Auto-generated method stub
		Doctor entity = repo.findById(id).orElseThrow(() -> new DocNotFoundException("Invalid Id"));
		DocModel model = new DocModel();
		BeanUtils.copyProperties(entity, model);
		return model;
	}

	@Override
	public String updateDoc(DocModel model) {
		// TODO Auto-generated method stub
		Doctor entity = repo.findById(model.getDocId()).orElseThrow(() -> new DocNotFoundException("Invalid Id"));
		BeanUtils.copyProperties(model, entity);
		repo.save(entity);
		return "updated Succesfully...";
	}

	@Override
	public String deleteDoc(int id) {
		// TODO Auto-generated method stub
		Doctor entity = repo.findById(id).orElseThrow(() -> new DocNotFoundException());
		repo.deleteById(id);
		return "Deleted Succesfully...";
	}

	@Override
	public Page<DocModel> showDocByPagination(Pageable pageable) {
	    // 1. Fetch the paginated entities from the database
	    Page<Doctor> all = repo.findAll(pageable);
	    List<DocModel> ldm = new ArrayList<>();
	    
	    // 2. Loop through each entity and calculate the discount/net salary
	    all.forEach(n -> {
	        DocModel dm = new DocModel();
	        BeanUtils.copyProperties(n, dm);
	        
	        // Apply your exact business logic here
	        if(dm.getFee()<=0) {
	        		throw new NegativeFeeFoundException("Fee must not be postive value");
	        }else if (dm.getFee() < 500.0) {
	            dm.setDiscount(10.0);
	        } else {
	            dm.setDiscount(20.0);
	        }
	        dm.setNetSalary(dm.getFee() - (dm.getFee() * dm.getDiscount() / 100f));
	        
	        ldm.add(dm);
	    });
	    
	    // 3. Wrap the processed list back into a PageImpl object with the total count
	    Page<DocModel> pmodel = new PageImpl<DocModel>(ldm, pageable, all.getTotalElements());
	    return pmodel;
	}
}
