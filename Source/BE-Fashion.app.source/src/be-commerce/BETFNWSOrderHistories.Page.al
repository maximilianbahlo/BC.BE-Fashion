/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407592 "BET FN WS Order Histories"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Order Histories';
    CardPageID = "BET FN WS Order History";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN WS Order History Header";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Webshop Order No."; Rec."Webshop Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Order No.';
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order No.';
                }
                field("Created at"; Rec."Created at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
                }
                field("Tracking No."; Rec."Tracking No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
                field("Package No."; Rec."Package No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package No.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Export XML")
            {
                ApplicationArea = All;
                Caption = 'Export XML';
                Tooltip = 'Export XML';
                Image = XMLFile;

                trigger OnAction()
                var
                    OrderHistoryExport_LX: XMLport "BET FN Order History Export";
                begin
                    Clear(OrderHistoryExport_LX);
                    OrderHistoryExport_LX.SetTableView(Rec);
                    OrderHistoryExport_LX.Run();
                end;
            }
        }
    }
}

