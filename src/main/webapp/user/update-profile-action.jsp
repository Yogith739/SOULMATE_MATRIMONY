<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.dao.*,com.soulnest.model.*,java.net.URLEncoder" %>
        <% User u=(User)session.getAttribute("user"); if(u==null){response.sendRedirect("../login.jsp");return;} String
            enc="UTF-8" ; try { request.setCharacterEncoding(enc); ProfileDAO pd=new ProfileDAO(); Profile
            p=pd.getProfileByUserId(u.getUserId()); if(p==null){p=new Profile();p.setUserId(u.getUserId());}
            p.setFullName(request.getParameter("fullName")); p.setPhoneNumber(request.getParameter("phoneNumber"));
            p.setGender(request.getParameter("gender")); String dobStr=request.getParameter("dob"); if(dobStr!=null &&
            !dobStr.isEmpty()){p.setDob(java.sql.Date.valueOf(dobStr));}
            p.setMotherTongue(request.getParameter("motherTongue")); p.setReligion(request.getParameter("religion"));
            p.setCaste(request.getParameter("caste")); p.setCity(request.getParameter("city"));
            p.setState(request.getParameter("state")); p.setEducation(request.getParameter("education"));
            p.setOccupation(request.getParameter("occupation"));
            p.setProfileCreatedBy(request.getParameter("profileCreatedBy"));
            p.setAboutMe(request.getParameter("aboutMe")); p.setRashi(request.getParameter("rashi"));
            p.setNakshathra(request.getParameter("nakshathra")); p.setHobbies(request.getParameter("hobbies"));
            p.setBloodGroup(request.getParameter("bloodGroup")); p.setLifestyle(request.getParameter("lifestyle"));
            p.setFamilyDetails(request.getParameter("familyDetails")); p.setHeight(request.getParameter("height"));
            p.setWeight(request.getParameter("weight")); p.setAnnualIncome(request.getParameter("annualIncome"));
            if(pd.saveProfile(p)){ response.sendRedirect("dashboard.jsp?msg="+URLEncoder.encode(" Updated!",enc));
            }else{ response.sendRedirect("profile.jsp?error="+URLEncoder.encode(" SaveFailed",enc)); } }catch(Exception
            ex){ String eM=ex.getMessage()!=null?ex.getMessage():"Error"; response.sendRedirect("profile.jsp?error="+URLEncoder.encode(eM,enc));
}
%>