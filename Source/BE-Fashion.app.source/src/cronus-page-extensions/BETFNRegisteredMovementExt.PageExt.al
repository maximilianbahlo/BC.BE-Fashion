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
            field("BET FN Transport Medium"; Rec."BET FN Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
                Editable = false;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Transport Medium Desc"; Rec."BET FN Transport Medium Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Warehouse Status"; Rec."BET FN Warehouse Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Status.';
                Editable = false;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            group("BET FN User")
            {
                Caption = 'User';
                field("BET FN Registering By User"; Rec."BET FN Registering By User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has registered the document.';
                    Editable = false;
                }
                field("BET FN Registering Time"; Rec."BET FN Registering Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Time.';
                    Editable = false;
                    Importance = Additional;
                }
            }
        }

        moveafter("BET FN Registering By User"; "Registering Date")

        addafter(General)
        {
            group("BET FN Whse. Replenishment")
            {
                Caption = 'Whse. Replenishment';
                Editable = false;
                Visible = ShowWhseMovRequests_G;
                field("BET FN Whse Rplnsht Frm Zn"; Rec."BET FN Whse Rplnsht Frm Zn")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Whse. Replenishment from Zone".';
                    Caption = 'Whse. Replenishment from Zone';
                    Editable = false;
                }
            }
            part("BET FN Regd WhseMvmt Rqst Pick"; "BET FN Regd WhseMvmt Rqst Pick")
            {
                ApplicationArea = All;
                SubPageLink = "Activity Type" = field(Type),
                              "No." = field("No.");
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
