<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.soulnest.dao.*, com.soulnest.model.*, java.net.URLEncoder, java.io.*, javax.servlet.http.Part, java.util.Collection"
        %>
        <% UserDAO ud=new UserDAO(); ProfileDAO pd=new ProfileDAO(); String
            fN=null,em=null,pw=null,ge=null,ph=null,db=null,re=null,ca=null,mt=null,ed=null,oc=null,ci=null,st=null,pP=null;
            try { Collection<Part> pts = request.getParts();
            if(pts != null) {
            for (Part p : pts) {
            String n = p.getName();
            if (p.getContentType() == null) {
            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
            StringBuilder sb = new StringBuilder(); String ln;
            while ((ln = br.readLine()) != null) sb.append(ln);
            String v = sb.toString();
            if ("fullName".equals(n)) fN=v; else if ("email".equals(n)) em=v; else if ("password".equals(n)) pw=v;
            else if ("gender".equals(n)) ge=v; else if ("phoneNumber".equals(n)) ph=v; else if ("dob".equals(n)) db=v;
            else if ("religion".equals(n)) re=v; else if ("caste".equals(n)) ca=v; else if ("motherTongue".equals(n))
            mt=v;
            else if ("education".equals(n)) ed=v; else if ("occupation".equals(n)) oc=v; else if ("city".equals(n))
            ci=v;
            else if ("state".equals(n)) st=v;
            } else if ("profilePhoto".equals(n) && p.getSize() > 0) {
            String fName = "p" + System.currentTimeMillis() + ".jpg";
            String uPath = application.getRealPath("/") + "uploads";
            File uDir = new File(uPath); if (!uDir.exists()) uDir.mkdirs();
            p.write(uPath + File.separator + fName); pP = "uploads/" + fName;
            }
            }
            }
            if (em != null && !em.isEmpty()) {
            int uid = ud.register(em, pw);
            if (uid > 0) {
            Profile prof = new Profile(); prof.setUserId(uid); prof.setFullName(fN); prof.setGender(ge);
            prof.setPhoneNumber(ph);
            if (db != null && !db.isEmpty()) prof.setDob(java.sql.Date.valueOf(db));
            prof.setReligion(re); prof.setCaste(ca); prof.setMotherTongue(mt); prof.setEducation(ed);
            prof.setOccupation(oc); prof.setCity(ci); prof.setState(st); prof.setProfilePhoto(pP);
            prof.setAboutMe("Seeking Soulmate");
            pd.saveProfile(prof);
            response.sendRedirect("login.jsp?msg=" + URLEncoder.encode("Registration Successful! Please Login.",
            "UTF-8"));
            } else { response.sendRedirect("register.jsp?error=" + URLEncoder.encode("Email already registered!",
            "UTF-8")); }
            }
            } catch (Exception ex) {
            response.sendRedirect("register.jsp?error=" + URLEncoder.encode("Registration failed: " + ex.getMessage(),
            "UTF-8"));
            }
            %>