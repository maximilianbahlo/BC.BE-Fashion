/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407886 "Registered Movement Ext" extends "Registered Movement"
{
    layout
    {
        addafter("No. Printed")
        {
            field("Transport Medium"; "Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
                Editable = false;
            }
            field("Transport Medium Description"; "Transport Medium Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
            }
            field("Whse. Status"; "Whse. Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Status.';
                Editable = false;
            }
            group(User)
            {
                Caption = 'User';
                field("Registering by User"; "Registering by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has registered the document.';
                    Editable = false;
                }
                field("Registering Time"; "Registering Time")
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
                field("Whse. Replenishment from Zone"; "Whse. Replenishment from Zone")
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
                field("Whse. Replenishment from Zone2"; "Whse. Replenishment from Zone")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Whse. Replenishment from Zone".';
                    Caption = 'Whse. Replenishment from Zone';
                    Editable = false;
                }
            }
            part(Control5079211; "Reg. Whse Mov. Req.PickSubform")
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
        ShowWhseMovRequests_G := (Type = Type::Movement) and ("Process Type" = "Process Type"::"Whse. Replenishment");
        ShowWhsePickRequests_G := (Type = Type::Movement) and ("Process Type" = "Process Type"::Pick);
    end;

    var
        ShowWhseMovRequests_G: Boolean;
        ShowWhsePickRequests_G: Boolean;
}
