package master.dao;
import java.sql.*;

//import master.dto.FoodDto;
import master.dto.RegisterDto;
import master.utilities.ConnectionFactory;
public class RegisterDao {
	private Connection cn=null;
	//private Statement st=null;
	private PreparedStatement ps=null;
	private ResultSet rs=null;
	//private String select_sql="SELECT * FROM FOOD";
	private String check_login_sql="select * from registration where uname=? and pass=?";
	private String insert_sql="INSERT INTO REGISTRATION VALUES(?,?,?)";
	//private String delete_sql="DELETE FROM FOOD WHERE FID=?";
	//private String update_sql="UPDATE FOOD SET FNAME = ?,PRICE = ? WHERE FID = ?";
	//private String search_fid_sql="SELECT * FROM FOOD WHERE FID=?";
	public boolean checkLogin(String uname,String pass)
	{
		boolean flag=false;
		try {
			ConnectionFactory cf=new ConnectionFactory();
			cn=cf.getConn();
			ps=cn.prepareStatement(check_login_sql);
			ps.setString(1,uname);
			ps.setString(2,pass);
			rs=ps.executeQuery();
			if(rs.next())
			{
				flag=true;
			}
		}	
		catch(SQLException se) {
			se.printStackTrace();
	}
		return flag;
	}
	public void insertData(RegisterDto rdto) {
		try {
			ConnectionFactory cf=new ConnectionFactory();
			cn=cf.getConn();
			ps=cn.prepareStatement(insert_sql);
			ps.setString(1, rdto.getUname());
			ps.setString(2, rdto.getPass());
			ps.setString(3, rdto.getNm());
			ps.executeUpdate();
			
		}	
		catch(SQLException se) {
			se.printStackTrace();
		}
	}
}
