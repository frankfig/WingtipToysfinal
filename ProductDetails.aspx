<%@ Page Title="Product Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"  CodeBehind="ProductDetails.aspx.cs" Inherits="WingtipToys.ProductDetails" %>
 <asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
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
     <asp:FormView ID="productDetail" runat="server"
        ItemType="WingtipToys.Models.Product" SelectMethod ="GetProduct" RenderOuterTable="false">
      <ItemTemplate>
         <div>
            <h1><%#:Item.ProductName %></h1>
         </div>
      <br />
         <table>
     <tr>
       <td>
    <img src="/Catalog/Images/<%#:Item.ImagePath %>" style="border:solid; height:300px" alt="<%#:Item.ProductName %>"/>
  </td>
    <td>&nbsp;</td>
     <td style="vertical-align: top; text-align:left;">
    <b>Description:</b><br /><%#:Item.Description %>
<br />
    <span><b>Price:</b>&nbsp;<%#: String.Format("{0:c}", Item.UnitPrice) %></span>
<br />
     <span><b>Product Number:</b>&nbsp;<%#:Item.ProductID%></span>
              <br />
            </td>
          </tr>
      </table>
   </ItemTemplate>
 </asp:FormView>
</asp:Content>
