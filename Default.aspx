<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Todo List Application</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }
        .container {
            max-width: 500px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .input-group {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        #txtTodoItem {
            flex: 1;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        #btnAdd {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        #btnAdd:hover {
            background-color: #45a049;
        }
        #lbTodos {
            list-style: none;
            padding: 0;
        }
        #lbTodos li {
            padding: 12px;
            background-color: #f9f9f9;
            margin-bottom: 8px;
            border-radius: 4px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        #lbTodos li:hover {
            background-color: #f0f0f0;
        }
        .delete-btn {
            background-color: #f44336;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 3px;
            cursor: pointer;
            font-size: 12px;
        }
        .delete-btn:hover {
            background-color: #da190b;
        }
        .empty-message {
            text-align: center;
            color: #999;
            padding: 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>📝 Todo List</h1>
            
            <div class="input-group">
                <asp:TextBox ID="txtTodoItem" runat="server" placeholder="Enter a new todo item..." />
                <asp:Button ID="btnAdd" runat="server" Text="Add" OnClick="BtnAdd_Click" />
            </div>

            <asp:ListBox ID="lbTodos" runat="server" Rows="10" Width="100%" 
                SelectionMode="Single" Style="display: none;"></asp:ListBox>

            <asp:Repeater ID="rptTodos" runat="server">
                <HeaderTemplate>
                    <ul id="lbTodos">
                </HeaderTemplate>
                <ItemTemplate>
                    <li>
                        <span><%# Eval("Text") %></span>
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" 
                            CommandArgument='<%# Eval("Value") %>'
                            OnCommand="BtnDelete_Command" CssClass="delete-btn" />
                    </li>
                </ItemTemplate>
                <FooterTemplate>
                    </ul>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Label ID="lblEmpty" runat="server" CssClass="empty-message" 
                Text="No todos yet. Add one to get started!" />
        </div>
    </form>
</body>
</html>
