<%@ Page Title="Welcome" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WingtipToys._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server"> 
                 <div id="TitleContent" style="text-align: center">
     <a runat="server" href="~/">
     <asp:Image ID="Image1" runat="server"
        ImageUrl="~/Images/logo.jpg" BorderStyle="None" />
     </a>
   <br/>
</div>
  <div id="CategoryMenu" style="text-align: center">
 <asp:ListView ID="categoryList"
 ItemType="WingtipToys.Models.Category"
 runat="server"
 SelectMethod="GetCategories" >
<ItemTemplate>
 <b style="font-size: large; font-style: normal">
 <a href="/ProductList.aspx?id=<%#: Item.CategoryID %>">
 <%#: Item.CategoryName %>
</a>
 </b>
 </ItemTemplate>
<ItemSeparatorTemplate> | </ItemSeparatorTemplate>
 </asp:ListView>
 </div>
    <h1><%: Title %>.</h1>
 <h2>Wingtip Toys can help you find the perfect gift.</h2>
 <p class="lead">We're all about transportation toys. You can order
 any of our toys today. Each toy listing has detailed
 information to help you choose the rigth toy.</p>
</asp:Content>
