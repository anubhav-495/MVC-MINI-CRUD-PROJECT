package com.mini.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@RequiredArgsConstructor
public class DocModel {
	
	public Integer docId;
	
	@NonNull
	public String docName;
	
	@NonNull
	public String hospAddress;
	
	@NonNull
	public Double fee;
	
	public Double discount;
	
	public Double netSalary;
}
