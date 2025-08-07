import java.util.*;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.sql.*;

public class RMS
{
    static Connection con;
    static boolean b1;

    public static void main(String[] args) throws Exception
    {
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/recipe_management", "root", "");
        Scanner sc=new Scanner(System.in);
        Food f=new Food();
        Encryption ep=new Encryption();
        Stack0 s = new Stack0(100);

        boolean b=true;
        b1=true;

        while(b1)
        {
            while(b)
            {
                System.out.println();
                System.out.println("Press 1 for Registration");
                System.out.println("Press 2 for Login");
                System.out.println("Press 3 for Logout");
                System.out.println("Press 4 for Login Details");
                System.out.println("Press 5 if you want to go further");
                System.out.print("Enter Your Choice : ");
                int c=sc.nextInt();
    
                switch(c)
                {
                    case 1:
                        ep.Registration();
                    break;
    
                    case 2:
                        System.out.println();
                        System.out.println("Enter username to login : ");
                        String username=sc.next();
    
                        ep.login(username);
                    break;
    
                    case 3:
                        System.out.println();
                        System.out.println("Enter username to login : ");
                        String username1=sc.next();
    
                        ep.logout(username1);
                    break;
    
                    case 4:
                        ep.logdetails();
                    break;
    
                    case 5:
                        b=false;
                    break;
    
                    default:
                        System.out.println();
                        System.out.println("Invalid Choice");
                    break;
                }
            }
    
            System.out.println();
            System.out.print("Enter Your Username : ");
            String user=sc.next();
            int ans=0;
            String sql="select isLogin from user where username=?";
            PreparedStatement pst=con.prepareStatement(sql);
            pst.setString(1, user);
            ResultSet rs1=pst.executeQuery();

            while(rs1.next())
            {
                ans=rs1.getInt(1);
            }
    
            if(ans==1)
            {
                f.search();
            }
    
            else
            {
                System.out.println();
                System.out.println("First Login to use Recipe Management System");
                b=true;
            }
        }
    }
}

class Encryption
{
    Scanner sc=new Scanner(System.in);

    String toMD5(String pass) throws Exception
    {
        MessageDigest md=MessageDigest.getInstance("MD5");
        byte hashByte[]=md.digest(pass.getBytes());
        BigInteger n=new BigInteger(1,hashByte);
        String hashText=n.toString(16);
        while(hashText.length()<32)
        {
            hashText="0"+hashText;
        }
        return hashText;
    }

    void Registration() throws Exception
    {
        System.out.print("Enter username : ");
        String username=sc.next();
        System.out.print("Enter Password : ");
        String pass=sc.next();

        String final_pass=toMD5(pass);

        String sql="insert into user(username, password) values(?,?)"; 
        PreparedStatement pst=RMS.con.prepareStatement(sql);
        pst.setString(1, username);
        pst.setString(2, final_pass);

        int n=pst.executeUpdate();
        System.out.println();
        System.out.println((n>0)? "Registration Successfull" : "Failed");
    }

    void login(String name) throws Exception
    {
        System.out.println();
        System.out.println("Enter Your Password : ");
        String pass=sc.next();

        String final_pass=toMD5(pass);
        String sql="select * from user where username=? and password=?";
        PreparedStatement pst=RMS.con.prepareStatement(sql);
        pst.setString(1, name);
        pst.setString(2, final_pass);
        ResultSet rs=pst.executeQuery();

        if(rs.next())
        {
            if(rs.getInt("isLogin")==0)
            {
                System.out.println();
                System.out.println("Login Succcessfully");
                System.out.println("Welcome "+name);

                String sql1="update user set isLogin=1 where username=?";
                PreparedStatement pst1=RMS.con.prepareStatement(sql1);
                pst1.setString(1,name);
                pst1.execute();
            }

            else
            {
                System.out.println();
                System.out.println("Already Loggedin");
            }
        }

        else
        {
            System.out.println();
            System.out.println("Please Register first if you registered then your username and password are invalid");
        }
    }

    void logout(String name) throws Exception
    {
        String sql="select * from user where username=?";
        PreparedStatement pst=RMS.con.prepareStatement(sql);
        pst.setString(1, name);
        ResultSet rs=pst.executeQuery();

        if(rs.next())
        {
            if(rs.getInt("isLogin") == 1)
            {
                System.out.println();
                System.out.println("Logout Succcessfully");
                System.out.println("Bye Bye "+name);

                String sql1="update user set isLogin=0 where username=?";
                PreparedStatement pst1=RMS.con.prepareStatement(sql1);
                pst1.setString(1,name);
                pst1.execute();
            }

            else
            {
                System.out.println();
                System.out.println("Already Loggedout");
            }
        }

        else
        {
            System.out.println("Please Register first if you registered then your username is invalid");
        }
    }

    void logdetails() throws Exception
    {
        String sql="select username,insertAt from user u join login_log ll on u.user_id=ll.user_id";
        PreparedStatement pst=RMS.con.prepareStatement(sql);
        ResultSet rs=pst.executeQuery();

        while(rs.next())
        {
            System.out.println();
            System.out.println("UserName : "+ rs.getString(1));
            System.out.println("Date & Time : "+ rs.getString(2));
        }
    }
}

class Stack0
{
    public String[] stackArray;
    public int top;
    public int maxSize;

    public Stack0(int size)
    {
        maxSize = size;
        stackArray = new String[maxSize];
        top = -1;
    }

    public void push(String dishName)
    {
        if (top == maxSize - 1)
        {
            System.out.println("Stack is full, cannot add more items.");
        }
        
        else
        {
            stackArray[++top] = dishName;
        }
    }

    public String pop()
    {
        if (top == -1)
        {
            System.out.println("No search history");
            return null;
        }
        
        else
        {
            return stackArray[top--];
        }
    }

    public void displayStack()
    {
        if (top == -1)
        {
            System.out.println("No search history");
        }
        
        else
        {
            System.out.println("Recent Searches:");
            for (int i = top; i >= 0; i--)
            {
                System.out.println(stackArray[i]);
                
            }
        }
    }
}

class DuplicateValueException extends Exception
{
    DuplicateValueException(String s)
    {
        super(s);
    }
}

class Food
{
    Scanner sc=new Scanner(System.in);
    public Food() throws SQLException
    {
        loadSearchHistory();
    }
    
    public void loadSearchHistory() throws SQLException
    {
        String q = "select Dish_Name from search_history";
        Statement st = RMS.con.createStatement();
        ResultSet rs = st.executeQuery(q);

        while (rs.next())
        {
            String data = rs.getString(1);
            s.push(data);
        }
    }

    Stack0 s = new Stack0(100);
    public void clearSearchHistory() throws SQLException
    {
        s = new Stack0(100);
    
        String deleteQuery = "DELETE FROM search_history";
        Statement st = RMS.con.createStatement();
        st.executeUpdate(deleteQuery);
    
        System.out.println("Search history cleared.");
    }

    void search() throws SQLException
    {
        System.out.println();
        System.out.println("Press 1 for Veg");
        System.out.println("Press 2 for non_veg");
        System.out.println("Press 3 for Dessert");
        System.out.println("Press 4 for Search with Dish name");
        System.out.println("Press 5 for Search with Ingredient");
        System.out.println("Press 6 for view search history");
        System.out.println("Press 7 for Exit");
        System.out.print("Enter Your Choice : ");
        int c1 = sc.nextInt();
        
        if(c1==1)
        {
            System.out.println();
            System.out.println("Press 1 for Gujarati");
            System.out.println("press 2 for Punjabi");
            System.out.println("press 3 for Chinese");
            System.out.println("press 4 for Bengali");
            System.out.println("press 5 for South-Indian");
            System.out.println("press 6 for Italian");
            System.out.print("Enter Your Choice : ");
            int c2 = sc.nextInt();

            Statement st=RMS.con.createStatement();
            String name = "";

            if(c2==1)
            {
                String s1="select * from Veg where food_type='Gujarati'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();
                
                String q2 = "Select recipe from veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equalsIgnoreCase(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            System.out.println(e.getMessage());
                        }
                    }

                    else
                    {
                        favourites_veg(name);
                    }
                }
            }

            else if(c2==2)
            {
                String s1="select * from Veg where food_type='Punjabi'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();
                

                String q2 = "Select recipe from veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
                
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }
                    
                    else
                    {
                        favourites_veg(name);
                    }
                }
            }

            else if(c2==3)
            {
                String s1="select * from Veg where food_type='Chinese'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();
                

                String q2 = "Select recipe from veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");
                
                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }

                    else
                    {
                        favourites_veg(name);
                    }
                }
            }

            else if(c2==4)
            {
                String s1="select * from Veg where food_type='Bengali'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();
                

                String q2 = "Select recipe from veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();

                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }
                        
                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }
                    
                    else
                    {
                        favourites_veg(name);
                    }
                }
            }
            
            else if(c2==5)
            {
                String s1="select * from Veg where food_type='South-Indian'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();
                

                String q2 = "Select recipe from veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }
                    
                    else
                    {
                        favourites_veg(name);
                    }
                }
            }

            else if(c2==6)
            {
                String s1="select * from Veg where food_type='Italian'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                System.out.println();
                sc.nextLine();
                name = sc.nextLine();
                

                String q2 = "Select recipe from veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }
                    
                    else
                    {
                        favourites_veg(name);
                    }
                }
            }

            else
            {
                System.out.println("Invalid Choice, please try again");
                search();
            }
        }

        else if(c1==2)
        {
            System.out.println();
            System.out.println("Press 1 for Thai");
            System.out.println("press 2 for Turkey");
            System.out.println("press 3 for Chinese");
            System.out.println("press 4 for Mexican");
            System.out.println("press 5 for Japanese");
            System.out.print("Enter Your Choice : ");
            int c2 = sc.nextInt();

            Statement st=RMS.con.createStatement();
            String name = "";

            if(c2==1)
            {
                String s1="select * from non_veg where food_type='Thai'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();

                String q2 = "Select recipe from non_veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next()) {
                        if(name.equals(rs3.getString(1))){
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }
                        
                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }

                    else
                    {
                        favourites_nonveg(name);
                    }
                }
            }

            else if(c2==2)
            {
                String s1="select * from non_veg where food_type='Turkey'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();

                String q2 = "Select recipe from non_veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }

                    else
                    {
                        favourites_nonveg(name);
                    }
                }
            }

            else if(c2==3)
            {
                String s1="select * from non_veg where food_type='Chinese'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();

                String q2 = "Select recipe from non_veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }
                    
                    else
                    {
                        favourites_nonveg(name);
                    }
                }
            }

            else if(c2==4)
            {
                String s1="select * from non_veg where food_type='Mexican'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();

                String q2 = "Select recipe from non_veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();

                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("If you want to add this recipe to favourites (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";
                int f = 0;

                if(a1.equalsIgnoreCase(ans))
                {
                    String q1 = "Select dish_name from favourites";
                    Statement st1 = RMS.con.createStatement();
                    ResultSet rs3 = st1.executeQuery(q1);
                    while (rs3.next())
                    {
                        if(name.equals(rs3.getString(1)))
                        {
                            f++;
                        }
                    }

                    if(f!=0)
                    {
                        try
                        {
                            throw new DuplicateValueException("Dish is already added to favourites");
                        }

                        catch(DuplicateValueException e)
                        {
                            e.printStackTrace();
                        }
                    }

                    else
                    {
                        favourites_nonveg(name);
                    }
                }
            }
            
            else if(c2==5)
            {
                String s1="select * from non_veg where food_type='Japanese'";
                ResultSet rs1=st.executeQuery(s1);
                System.out.println();

                while(rs1.next())
                {
                    System.out.println(rs1.getString(1));
                }

                System.out.println();
                System.out.print("If you want recipe of any dish among these then type it's name : ");
                sc.nextLine();
                name = sc.nextLine();

                String q2 = "Select recipe from non_veg where dish_name = '" + name + "'";
                ResultSet rs2 = st.executeQuery(q2);
                System.out.println();
        
                System.out.println("--------------------------------------------------");
                while (rs2.next())
                {
                    System.out.println(rs2.getString(1));
                }
                System.out.println("--------------------------------------------------");

                System.out.println();
                System.out.print("Do you want to add this recipe to favourites ? Answer in (Yes/no) : ");
                String ans=sc.nextLine();
                String a1="yes";

                if(a1.equalsIgnoreCase(ans))
                {
                    favourites_nonveg(name);
                }
            }

            else
            {
                System.out.println("Invalid Choice, please try again");
                search();
            }
        }

        else if(c1==3)
        {
            String s1="select * from dessert";
            Statement st=RMS.con.createStatement();
            ResultSet rs1=st.executeQuery(s1);
            System.out.println();

            while(rs1.next())
            {
                System.out.println(rs1.getString(1));
            }

            System.out.println();
            System.out.print("If you want recipe of any dish among these then type it's name : ");
            String dnm=sc.next();
            String q="select * from dessert where Dessert_name = ?";
            PreparedStatement pst=RMS.con.prepareStatement(q);
            pst.setString(1, dnm);

            ResultSet rs=pst.executeQuery();
            System.out.println("--------------------------------------------------");
            while(rs.next())
            {
                System.out.println("Dessert name : "+rs.getString(1));
                System.out.println();
                System.out.println("Ingredients : "+rs.getString(2));
                System.out.println();
                System.out.println("Recipe : "+rs.getString(3));
            }
            System.out.println("--------------------------------------------------");

            System.out.println();
            System.out.print("Do you want to add this recipe to favourites ? Answer in (Yes/no) : ");
            String ans=sc.nextLine();
            String a1="yes";
            int f = 0;

            if(a1.equalsIgnoreCase(ans))
            {
                String q1 = "Select dish_name from favourites";
                Statement st1 = RMS.con.createStatement();
                ResultSet rs3 = st1.executeQuery(q1);
                while (rs3.next())
                {
                    if(dnm.equals(rs3.getString(1)))
                    {
                        f++;
                    }
                }

                if(f!=0)
                {
                    try
                    {
                        throw new DuplicateValueException("Dish is already added to favourites");
                    }

                    catch(DuplicateValueException e)
                    {
                        e.printStackTrace();
                    }
                }

                else
                {
                    favourites_nonveg(dnm);
                }
            }
        }

        else if(c1==4)
        {
            String q="call SearchDish(?)";
            CallableStatement cst=RMS.con.prepareCall(q);
            
            System.out.print("Enter Dish name : ");
            String name=sc.next();
            cst.setString(1,name);
            s.push(name);

            try
            {
                ResultSet rs=cst.executeQuery();
                System.out.println("-----------------------------------------");
                while(rs.next())
                {
                    System.out.println(rs.getString(1));
                    System.out.println();
                    System.out.println("Ingredients");
                    System.out.println(rs.getString(2));
                    System.out.println();
                    System.out.println(rs.getString(3));
                }
                System.out.println("-----------------------------------------");
            }
            
            catch(Exception e)
            {
                System.out.println("The Dish you have entered is not avaible");
            }
            
            finally
            {
                String q1="insert into search_history(Dish_Name) values ('"+name+"')";
                Statement st=RMS.con.createStatement();
                st.execute(q1);
            }
        }

        else if(c1==5)
        {
            String q="call get_dishes_by_ingredients(?)";
            CallableStatement cst=RMS.con.prepareCall(q);
            
            sc.nextLine();
            System.out.print("Enter Ingredients (like Ingredient1,Ingredient2) : ");
            String name=sc.nextLine();

            String iname[]=name.split(",");

            for(int i=0;i<iname.length;i++)
            {
                cst.setString(1,iname[i]);
            }
            
            try
            {
                ResultSet rs=cst.executeQuery();
                System.out.println("-----------------------------------------");
                while(rs.next())
                {
                    System.out.println();
                    System.out.println(rs.getString(1));
                }
                System.out.println("-----------------------------------------");
            }
            
            catch(Exception e)
            {
                System.out.println("The Dish is not avaible");
            }
        }

        else if(c1==6)
        {
            if (c1 == 6)
            {
                s.displayStack();
                System.out.println("\nWould you like to clear the search history?");
                System.out.print("Press 1 to clear, any other key to continue: ");
                int clearChoice = sc.nextInt();
                
                if (clearChoice == 1)
                {
                    clearSearchHistory();
                }
            }
        }

        else if(c1==7)
        {
            RMS.b1=false;
        }

        else
        {
            System.out.println();
            System.out.println("Invalid choice, try again");
            search();
        }
    }

    void favourites_veg(String name) throws SQLException
    {
        String q3="select * from veg where dish_name = '"+name+"'";
        Statement st1=RMS.con.createStatement();
        ResultSet rs3=st1.executeQuery(q3);
        String dname="";
        String ft="";
        String ingre="";
        String recipe="";

        while(rs3.next())
        {
            dname=rs3.getString(1);
            ft=rs3.getString(2);
            ingre=rs3.getString(3);
            recipe=rs3.getString(4);
        }

        String q4="insert into favourites values(?,?,?,?)";
        PreparedStatement pst=RMS.con.prepareStatement(q4);
        pst.setString(1, dname);
        pst.setString(2, ft);
        pst.setString(3, ingre);
        pst.setString(4, recipe);

        int n=pst.executeUpdate();
        System.out.println();
        System.out.println((n != 0) ? "Added To Favourites Successfully" : "Failed");
    }

    void favourites_nonveg(String name) throws SQLException
    {
        String q3="select * from non_veg where dish_name = '"+name+"'";
        Statement st1=RMS.con.createStatement();
        ResultSet rs3=st1.executeQuery(q3);
        String dname="";
        String ft="";
        String ingre="";
        String recipe="";

        while(rs3.next())
        {
            dname=rs3.getString(1);
            ft=rs3.getString(2);
            ingre=rs3.getString(3);
            recipe=rs3.getString(4);
        }

        String q4="insert into favourites values(?,?,?,?)";
        PreparedStatement pst=RMS.con.prepareStatement(q4);
        pst.setString(1, dname);
        pst.setString(2, ft);
        pst.setString(3, ingre);
        pst.setString(4, recipe);

        int n=pst.executeUpdate();
        System.out.println();
        System.out.println((n != 0) ? "Added To Favourites Successfully" : "Failed");
    }

    void favourites_dessert(String name) throws SQLException
    {
        String q3="select * from dessert where dessert_name = '"+name+"'";
        Statement st1=RMS.con.createStatement();
        ResultSet rs3=st1.executeQuery(q3);
        String dname="";
        String ft="";
        String ingre="";
        String recipe="";

        while(rs3.next())
        {
            dname=rs3.getString(1);
            ft=rs3.getString(2);
            ingre=rs3.getString(3);
            recipe=rs3.getString(4);
        }

        String q4="insert into favourites values(?,?,?,?)";
        PreparedStatement pst=RMS.con.prepareStatement(q4);
        pst.setString(1, dname);
        pst.setString(2, ft);
        pst.setString(3, ingre);
        pst.setString(4, recipe);

        int n=pst.executeUpdate();
        System.out.println();
        System.out.println((n != 0) ? "Added To Favourites Successfully" : "Failed");
    }
}