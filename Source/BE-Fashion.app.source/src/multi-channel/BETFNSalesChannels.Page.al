/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
page 5232573 "BET FN Sales Channels"
{
    ApplicationArea = All;
    Caption = 'Sales Channels';
    PageType = List;
    SourceTable = "BET FN Sales Channel";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field("Use Receiving Address"; Rec."Use Receiving Address")
                {
                    ToolTip = 'Specifies whether to use the Receiving Address.';
                    ApplicationArea = All;
                }
                field("Create Whse. Shpmt. on Release"; Rec."Create Whse. Shpmt. on Release")
                {
                    ToolTip = 'Specifies that a Warehouse Shipment is created automatically on Release. Locations used in combination with this Sales Channel need to have the "Require Shipment" flag.';
                    ApplicationArea = All;
                }
                field("Require Availability Check"; Rec."Require Availability Check")
                {
                    ToolTip = 'Specifies that orders created via this Sales Channel require an availability check before they can be released.';
                    ApplicationArea = All;
                }
                field("In-house Collection"; Rec."In-house Collection")
                {
                    ToolTip = 'Specifies that the wares will be collected in-house, so they do not need to leave the store.';
                    ApplicationArea = All;
                }
                field("Default Order Type"; Rec."Default Order Type")
                {
                    ToolTip = 'Specifies the Order Type (variable) to use when creating Sales Orders via this Sales Channel.';
                    ApplicationArea = All;
                }
                field("Default Shipping Agent Code"; Rec."Default Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code to use when creating Sales Orders via this Sales Channel.';
                    ApplicationArea = All;
                }
                field("Send E-Mails from BC"; Rec."Send E-Mails from BC")
                {
                    ToolTip = 'Specifies whether to send emails directly from Business Central.';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(navigation)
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
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5079296), "No." = field(Code);
                    ShortCutKey = 'Alt+D';
                    ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                }
                action(DimensionsMultiple)
                {
                    AccessByPermission = TableData Dimension = R;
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
