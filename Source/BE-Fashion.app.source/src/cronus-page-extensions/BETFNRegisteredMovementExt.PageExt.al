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
            field("Transport Medium"; Rec."BET FN Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
                Editable = false;
            }
            field("Transport Medium Description"; Rec."BET FN Transport Medium Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
            }
            field("Whse. Status"; Rec."BET FN Warehouse Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Status.';
                Editable = false;
            }
            group(User)
            {
                Caption = 'User';
                field("Registering by User"; Rec."BET FN Registering By User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has registered the document.';
                    Editable = false;
                }
                field("Registering Time"; Rec."BET FN Registering Time")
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
                field("Whse. Replenishment from Zone"; Rec."BET FN Whse Rplnsht Frm Zn")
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
                field("Whse. Replenishment from Zone2"; Rec."BET FN Whse Rplnsht Frm Zn")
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
        ShowWhseMovRequests_G := (Rec.Type = Rec.Type::Movement) and (Rec."BET FN Process Type" = Rec."BET FN Process Type"::"Whse. Replenishment");
        ShowWhsePickRequests_G := (Rec.Type = Rec.Type::Movement) and (Rec."BET FN Process Type" = Rec."BET FN Process Type"::Pick);
    end;

    var
        ShowWhseMovRequests_G: Boolean;
        ShowWhsePickRequests_G: Boolean;
}
