package com.mini.service;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import com.mini.model.DocModel;

public interface IDocService {
	public String registerDoc(DocModel model);
	public List<DocModel> viewDoc();
	public DocModel showDocId(int id);
	public String updateDoc(DocModel model);
	public String deleteDoc(int id);
	public Page<DocModel> showDocByPagination(Pageable pageable);
}
