using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BNES.suspend
{
	public partial class suspend : System.Web.UI.MasterPage
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            if (Session["id"] == null)
            {
                Response.Redirect("../login.aspx");
            }
        }
	}
}