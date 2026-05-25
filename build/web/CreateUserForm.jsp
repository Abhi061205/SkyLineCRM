<html>
    <head> 
        
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
   
    
    <style>
        .formclass{
            width: 40%;
            padding: 20px;
            background: linear-gradient(to bottom right,purple,deeppink);
            color: white;
            margin-top: 50px;
        }
    </style>
    </head>
    
    <link rel="stylesheet"  href="header.css">
    
    <body>
         <ul>
            <li><a href="#"><span class="brandname">SkyLine CRM</span></a></li>
            <li class="datashift"><a href="Logout.jsp"class="btn btn-info btn-sm">Logout</a></li>
            <%
                String ses_name=(String)session.getAttribute("session_name");
                
                String final_name=ses_name.toUpperCase();
             %>
            <li class="datashift"><a href="#">Welcome <% out.print(final_name);%></a></li>
        </ul>
        
        <div class="container">
            <form name="f1" action="addNewUser.jsp" class="formclass" method="post">
                <h5 class="mb-3 text-center text-warning">New CRM User Registration</h5>
                
                <div class="form-group">
                    <label>First Name</label>
                    <input type="text" name="fname" class="form-control"> 
                </div>
                
                  <div class="form-group">
                    <label>Last Name</label>
                    <input type="text" name="lname" class="form-control"> 
                </div>
                
                  <div class="form-group">
                    <label>Phone No</label>
                    <input type="number" name="phoneno" class="form-control"> 
                </div>
                
                  <div class="form-group">
                    <label>Email ID</label>
                    <input type="email" name="email" class="form-control"> 
                </div>
                
                <div class="form-group">
                    <label>UserName</label>
                    <input type="text" name="uname" class="form-control"> 
                </div>
                
                <div class="form-group">
                    <label>Password</label>
                    <input type="text" name="pass" class="form-control"> 
                </div>
                
                <div class="form-group">
                    <button class="btn btn-warning btn-sm" type="submit">Create User</button>
                    <button class="btn btn-warning btn-sm" type="reset">Reset</button>
                </div>
               
            </form>
            
        </div>
    </body>
</html>