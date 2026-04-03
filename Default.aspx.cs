using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Default : System.Web.UI.Page
    {
        private List<string> TodoItems
        {
            get
            {
                if (Session["TodoItems"] == null)
                {
                    Session["TodoItems"] = new List<string>();
                }
                return (List<string>)Session["TodoItems"];
            }
            set
            {
                Session["TodoItems"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTodos();
            }
        }

        protected void BtnAdd_Click(object sender, EventArgs e)
        {
            string todoText = txtTodoItem.Text.Trim();
            
            if (string.IsNullOrEmpty(todoText))
            {
                return;
            }

            var items = TodoItems;
            items.Add(Guid.NewGuid().ToString() + "|" + todoText);
            TodoItems = items;

            txtTodoItem.Text = string.Empty;
            LoadTodos();
        }

        protected void BtnDelete_Command(object sender, CommandEventArgs e)
        {
            string itemId = e.CommandArgument.ToString();
            var items = TodoItems;
            
            for (int i = items.Count - 1; i >= 0; i--)
            {
                if (items[i].StartsWith(itemId + "|"))
                {
                    items.RemoveAt(i);
                    break;
                }
            }
            
            TodoItems = items;
            LoadTodos();
        }

        private void LoadTodos()
        {
            var items = TodoItems;
        
            if (items.Count == 0)
            {
                rptTodos.Visible = false;
                lblEmpty.Visible = true;
            }
            else
            {
                var listItems = new List<ListItem>();
                foreach (var item in items)
                {
                    var parts = item.Split(new[] { '|' }, 2);
                    if (parts.Length == 2)
                    {
                        listItems.Add(new ListItem(parts[1], parts[0]));
                    }
                }
            
                rptTodos.Visible = true;
                lblEmpty.Visible = false;
                rptTodos.DataSource = listItems;
                rptTodos.DataBind();
            }
        }
    }
