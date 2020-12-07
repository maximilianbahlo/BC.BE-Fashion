/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407886 "BET FN Registered Movement Ext" extends "Registered Movement"
{
    layout
    {
        addafter("No. Printed")
        {
            field("Transport Medium"; "BET FN Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
                Editable = false;
            }
            field("Transport Medium Description"; "BET FN Transport Medium Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
            }
            field("Whse. Status"; "BET FN Warehouse Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Status.';
                Editable = false;
            }
            group(User)
            {
                Caption = 'User';
                field("Registering by User"; "BET FN Registering By User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has registered the document.';
                    Editable = false;
                }
                field("Registering Time"; "BET FN Registering Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Time.';
                    Editable = false;
                    Importance = Additional;
                }
            }
        }

        moveafter("Registering by User"; "Registering Date")

        addafter(General)
        {
            group("Whse. Replenishment")
            {
                Caption = 'Whse. Replenishment';
                Editable = false;
                Visible = ShowWhseMovRequests_G;
                field("Whse. Replenishment from Zone"; "BET FN Whse Rplnsht Frm Zn")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Whse. Replenishment from Zone".';
                    Editable = false;
                }
            }
            group(Control5079207)
            {
                Caption = 'Whse. Replenishment';
                Editable = false;
                Visible = ShowWhseMovRequests_G;
                field("Whse. Replenishment from Zone2"; "BET FN Whse Rplnsht Frm Zn")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Whse. Replenishment from Zone".';
                    Caption = 'Whse. Replenishment from Zone';
                    Editable = false;
                }
            }
            part(Control5079211; "BET FN Regd WhseMvmt Rqst Pick")
            {
                ApplicationArea = All;
                SubPageLink = "Activity Type" = FIELD(Type),
                              "No." = FIELD("No.");
                Visible = ShowWhsePickRequests_G;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowWhseMovRequests_G := (Type = Type::Movement) and ("BET FN Process Type" = "BET FN Process Type"::"Whse. Replenishment");
        ShowWhsePickRequests_G := (Type = Type::Movement) and ("BET FN Process Type" = "BET FN Process Type"::Pick);
    end;

    var
        ShowWhseMovRequests_G: Boolean;
        ShowWhsePickRequests_G: Boolean;
}
