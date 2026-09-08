/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
page 5232573 "BET FN Sales Channels"
{
    AccessByPermission = tabledata "BET FN Sales Channel" = r;
    ApplicationArea = All;
    Caption = 'Sales Channels';
    PageType = List;
    SourceTable = "BET FN Sales Channel";
    UsageCategory = Administration;
    Extensible = true;
    Permissions = tabledata "BET FN Sales Channel" = r;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Use Receiving Address"; Rec."Use Receiving Address")
                {
                }
                field("Create Whse. Shpmt. on Release"; Rec."Create Whse. Shpmt. on Release")
                {
                }
                field("Require Availability Check"; Rec."Require Availability Check")
                {
                }
                field("In-house Collection"; Rec."In-house Collection")
                {
                }
                field("Default Order Type"; Rec."Default Order Type")
                {
                }
                field("Default Shipping Agent Code"; Rec."Default Shipping Agent Code")
                {
                }
                field("Send Mails from BC"; Rec."Send Mails from BC")
                {
                }
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            group(Dimensions)
            {
                Caption = 'Dimensions';
                Image = Dimensions;
                action(DimensionsSingle)
                {
                    ApplicationArea = Dimensions;
                    Caption = 'Dimensions-Single';
                    Image = Dimensions;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5079296), "No." = field(Code);
                    ShortcutKey = 'Alt+D';
                    ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                }
                action(DimensionsMultiple)
                {
                    AccessByPermission = tabledata Dimension = r;
                    ApplicationArea = Dimensions;
                    Caption = 'Dimensions-Multiple';
                    Image = DimensionSets;
                    ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';

                    trigger OnAction()
                    var
                        BETFNSalesChannel: Record "BET FN Sales Channel";
                        DefaultDimMultiple: Page "Default Dimensions-Multiple";
                    begin
                        CurrPage.SetSelectionFilter(BETFNSalesChannel);
                        DefaultDimMultiple.SetMultiRecord(BETFNSalesChannel, Rec.FieldNo(Code));
                        DefaultDimMultiple.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(DimensionsSingle_Promoted; DimensionsSingle)
                {
                }
                actionref(DimensionsMultiple_Promoted; DimensionsMultiple)
                {
                }
            }
        }
    }
}
