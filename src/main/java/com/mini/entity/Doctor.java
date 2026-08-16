package com.mini.entity;

import java.time.LocalDateTime;

import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.SQLDelete;
import org.hibernate.annotations.SQLRestriction;
import org.hibernate.annotations.UpdateTimestamp;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.SequenceGenerator;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;

@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Table(name="MVC_DOCTOR")
@SQLDelete(sql = "UPDATE MVC_DOCTOR SET active_sw='inactive' WHERE DOC_ID =? AND update_count=?")
@SQLRestriction(value = "active_sw <> 'inactive'")
public class Doctor {
	
	@Id
	@SequenceGenerator(name = "SEQ1" , sequenceName ="DOC_SEQ",allocationSize =1,initialValue = 1)
	@GeneratedValue(strategy = GenerationType.SEQUENCE,generator = "SEQ1")
	@Column(name = "DOC_ID")
	public Integer docId;
	@NonNull
	@Column(name = "DOC_NAME", length = 50)
	public String docName;
	@NonNull
	@Column(name = "H_ADDRESS", length = 100)
	public String hospAddress;
	@NonNull
	@Column(name = "FEE")
	public Double fee;
	
	@Version
	Integer updateCount;
	
	@CreationTimestamp
	@Column(insertable = true, updatable = false)
	LocalDateTime register;
	
	@UpdateTimestamp
	@Column(insertable = false,updatable = true)
	LocalDateTime lastupdate;
	
	@Column(length = 60,insertable =false ,updatable = true)
	String updatedBy;
	
	@Column(length = 60,insertable =true,updatable = false)
	String createdBy;
	
	@Column(length = 20)
	String active_sw="active";

}
