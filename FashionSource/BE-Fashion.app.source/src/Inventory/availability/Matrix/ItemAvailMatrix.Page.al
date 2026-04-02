namespace BeTerna.Fashion.Inventory.Availability.Matrix;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using BeTerna.Fashion.Inventory.Availability.Entry;
using BeTerna.Fashion.Inventory.Availability;

page 5407744 "Item Avail Matrix"
{
    ApplicationArea = All;
    Caption = 'Item Availability Matrix (BETA)';
    PageType = Card;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Availability Parameter";
    SourceTableTemporary = true;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item No. Filter"; TempAvailabilityParameter."Item No. Filter")
                {
                    Caption = 'Item No. Filter';

                    trigger OnValidate()
                    begin
                        AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                      TempAvailabilityParameter.FieldNo("Item No. Filter"),
                                                                      TempAvailabilityParameter."Item No. Filter");
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList: Page "Item List";
                    begin
                        ItemList.LookupMode(true);
                        if ItemList.RunModal() = Action::LookupOK then begin
                            Clear(TempAvailabilityParameter."Item No. Filter");
                            AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                          TempAvailabilityParameter.FieldNo("Item No. Filter"),
                                                                          ItemList.GetSelectionFilter());
                        end;
                    end;
                }
                field("Item No. 2 Filter"; TempAvailabilityParameter."Item No. 2 Filter")
                {
                    Caption = 'Item No. 2 Filter';
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                      TempAvailabilityParameter.FieldNo("Item No. 2 Filter"),
                                                                      TempAvailabilityParameter."Item No. 2 Filter");
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemLookup: Page "Item Lookup";
                    begin
                        ItemLookup.LookupMode(true);
                        if ItemLookup.RunModal() = Action::LookupOK then begin
                            Clear(TempAvailabilityParameter."Item No. 2 Filter");
                            AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                          TempAvailabilityParameter.FieldNo("Item No. 2 Filter"),
                                                                          ItemLookup.BETFN_GetSelectionFilterItemNo2());
                        end;
                    end;
                }
                field("Colour Filter"; TempAvailabilityParameter."Colour Filter")
                {
                    Caption = 'Colour Filter';

                    trigger OnValidate()
                    begin
                        AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                      TempAvailabilityParameter.FieldNo("Colour Filter"),
                                                                      TempAvailabilityParameter."Colour Filter");
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNColours: Page "BET FN Colours";
                    begin
                        BETFNColours.LookupMode(true);
                        if BETFNColours.RunModal() = Action::LookupOK then begin
                            Clear(TempAvailabilityParameter."Colour Filter");
                            AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                          TempAvailabilityParameter.FieldNo("Colour Filter"),
                                                                          BETFNColours.GetSelectionFilter());
                        end;
                    end;
                }
                field("Size Run Filter"; TempAvailabilityParameter."Size Run Filter")
                {
                    Caption = 'Size Run Filter';

                    trigger OnValidate()
                    begin
                        AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                      TempAvailabilityParameter.FieldNo("Size Run Filter"),
                                                                      TempAvailabilityParameter."Size Run Filter");
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNSizeRunList: Page "BET FN Size Run List";
                    begin
                        BETFNSizeRunList.LookupMode(true);
                        if BETFNSizeRunList.RunModal() = Action::LookupOK then begin
                            Clear(TempAvailabilityParameter."Size Run Filter");
                            AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                                           TempAvailabilityParameter.FieldNo("Size Run Filter"),
                                                                           BETFNSizeRunList.GetSelectionFilter());
                        end;
                    end;
                }
                field("Location Filter"; TempAvailabilityParameter."Location Filter")
                {
                    Caption = 'Location Filter';

                    trigger OnValidate()
                    begin
                        AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                           TempAvailabilityParameter.FieldNo("Location Filter"),
                                                           TempAvailabilityParameter."Location Filter");
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList: Page "Location List";
                    begin
                        LocationList.LookupMode(true);
                        if LocationList.RunModal() = Action::LookupOK then begin
                            Clear(TempAvailabilityParameter."Location Filter");
                            AvailabilityFacade.SetFilter(TempAvailabilityParameter,
                                                               TempAvailabilityParameter.FieldNo("Location Filter"),
                                                               LocationList.GetSelectionFilter());
                        end;
                    end;
                }
                field("Show All Colours"; TempAvailabilityParameter."Show All Colours")
                {
                    Caption = 'All colours (else act. colour season)';
                }
                field("Do Not Handle Neg. Avail."; TempAvailabilityParameter."Do Not Handle Neg. Avail.")
                {
                    Caption = 'Do Not Handle Negative Availability';
                    Importance = Additional;
                }
                field("Cumulative Availability"; TempAvailabilityParameter."Cumulative Availability")
                {
                    Caption = 'Cumulative Availability';
                    Importance = Additional;
                }
                field("Use Avail. Apply Entries"; TempAvailabilityParameter."Use Avail. Apply Entries")
                {
                    Caption = 'Use Availability Apply Entries';
                    Importance = Additional;
                }
                field("Product Planning Quantity"; TempAvailabilityParameter."Product Planning Quantity")
                {
                    Caption = 'Product Planning Quantity';
                    Importance = Additional;
                }
            }
            part(ItemAvailMatrixSub; "Item Avail Matrix Sub")
            {
            }
        }
        area(FactBoxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                Provider = ItemAvailMatrixSub;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                Provider = ItemAvailMatrixSub;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control5079202; "Item Replenishment FactBox")
            {
                Provider = ItemAvailMatrixSub;
                SubPageLink = "No." = field("Item No.");
            }
        }

    }
    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Start Calculation")
                {
                    Caption = 'Calculate Availability';
                    ToolTip = 'Calculates the Availability';
                    Image = Refresh;
                    ShortcutKey = 'F7';

                    trigger OnAction()
                    begin
                        CallCalculation();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Start Calculation_Promoted"; "Start Calculation")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        InitializePage();
    end;

    /// <summary>
    /// Initializes the page by clearing the Rec and set up necessary fields.
    /// </summary>
    local procedure InitializePage()
    var
    begin
        Clear(Rec);

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;


        AvailabilityFacade.SetFilter(
            TempAvailabilityParameter,
            TempAvailabilityParameter.FieldNo("Location Filter"),
            BETFNFashionSetup."Central Warehouse Whole Sale"
        );

        TempAvailabilityParameter."Show All Colours" := not BETFNFashionSetup."Use Colour Seasons";
    end;

    /// <summary>
    /// Calls the availability calculation to set the parameters and get the availability for items.
    /// </summary>
    local procedure CallCalculation()
    var
        TempAvailability_Matrix: Record "Availability Entry" temporary;
        TempAvailabilityEntry: Record "Availability Entry" temporary;
        TempAvailabilityApplyEntry: Record "Availability Apply Entry" temporary;
        TempAvailability_Items: Record "Availability Entry" temporary;
        TempItemVariant: Record "Item Variant" temporary;
        AvailCalculationMatrixMgt: Codeunit "Avail Calculation Matrix Mgt";
    begin
        AvailCalculationMatrixMgt.GetAvailabilityForItems(TempAvailabilityParameter,
                                                          TempAvailability_Matrix,
                                                          TempAvailabilityEntry,
                                                          TempAvailabilityApplyEntry,
                                                          TempAvailability_Items,
                                                          TempItemVariant);

        CurrPage.ItemAvailMatrixSub.Page.SetParameters(TempAvailability_Matrix,
                                                       TempAvailabilityParameter,
                                                       TempAvailability_Items,
                                                       TempAvailabilityEntry,
                                                       TempAvailabilityApplyEntry,
                                                       TempItemVariant);
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TempAvailabilityParameter: Record "Availability Parameter" temporary;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        AvailabilityFacade: Codeunit "Availability Facade";
        UseAssignedColours: Boolean;
}
