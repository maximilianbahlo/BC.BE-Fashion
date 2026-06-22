namespace BeTerna.Fashion.EDI;

using Microsoft.Sales.Customer;

pageextension 5617301 "CustomerList Ext" extends "Customer List"
{
    trigger OnOpenPage()
    var
        Notification: Notification;
        NewLabelTok: Label 'Welcome to your new AL extension. Remember that object names and IDs should be unique across all extensions. AL snippets start with t*, like tpageext - give them a try and happy coding!', Locked = true;
    begin
        Notification.Message(NewLabelTok);
    end;
}