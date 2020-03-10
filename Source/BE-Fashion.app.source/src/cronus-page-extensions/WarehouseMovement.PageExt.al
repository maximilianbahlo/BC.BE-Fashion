pageextension 5079230 "Warehouse Movement Ext" extends "Warehouse Movement"
{
    layout
    {
        addafter("No.")
        {
            field("Location Code"; "Location Code")
            {
                Editable = EditWhseMovRequests_G;
            }
        }

        modify("Breakbulk Filter")
        {
            Visible = false;
        }

        addafter("Sorting Method")
        {
            field("Process Type"; "Process Type")
            {
                Editable = false;
            }
            field("Whse. Replenishment No."; "Whse. Replenishment No.")
            {
                Editable = false;
            }
            field("Transport Medium"; "Transport Medium")
            {
            }
            field("Transport Medium Description"; "Transport Medium Description")
            {
            }
            field("Whse. Status"; "Whse. Status")
            {
            }
            group(User)
            {
                Caption = 'User';
            }
            field("Created Date"; "Created Date")
            {
                Importance = Additional;
            }
            field("Created Time"; "Created Time")
            {
                Importance = Additional;
            }
            field("Created by user"; "Created by user")
            {
                Importance = Additional;
            }
        }
    }

    actions
    {
        modify(List)
        {
            ShortCutKey = 'Shift+Ctrl+L';
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowWhseMovRequests_G := (Type = Type::Movement) and ("Process Type" = "Process Type"::"Whse. Replenishment");
        EditWhseMovRequests_G := ShowWhseMovRequests_G and ("Whse. Replenishment No." = '');
        ShowWhsePickRequests_G := (Type = Type::Movement) and ("Process Type" = "Process Type"::Pick);
        CurrPage.Update(false);
    end;

    var
        ShowWhseMovRequests_G: Boolean;
        EditWhseMovRequests_G: Boolean;
        ShowWhsePickRequests_G: Boolean;
}
