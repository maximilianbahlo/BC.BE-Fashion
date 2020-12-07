/// <summary>
/// [sales-price-export]
/// Modules: 
/// </summary>
report 5079304 "BET FN Sales Price List Export"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesPriceListExport.rdlc';
    Caption = 'Sales Price List';

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No. 2", "BET FN Main Waregroup", "Item Category Code", "BET FN Season";

            trigger OnAfterGetRecord()
            var
                MasterDataMgt_LC: Codeunit "BET FN Sales Price Export Mgt";
            begin
                MasterDataMgt_LC.CalculateSalesPrices(Item, Level_G, PriceGroup1_G, PriceGroup2_G, Date_G, Currency1_G, Currency2_G);
                CurrReport.Quit();
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(Date; Date_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Date';
                        ToolTip = 'Specifies the Date.';
                    }
                    field(PriceGroup1; PriceGroup1_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Pricegroup 1';
                        ToolTip = 'Specifies the Customer Price Group 1.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerPriceGroup_LT: Record "Customer Price Group";
                        begin
                            PriceGroup1_G := '';
                            if Page.RunModal(0, CustomerPriceGroup_LT) = Action::LookupOK then
                                PriceGroup1_G := CustomerPriceGroup_LT.Code;
                        end;
                    }
                    field(PriceGroup2; PriceGroup2_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Pricegroup 2';
                        ToolTip = 'Specifies the Customer Price Group 2.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerPriceGroup_LT: Record "Customer Price Group";
                        begin
                            PriceGroup2_G := '';
                            if Page.RunModal(0, CustomerPriceGroup_LT) = Action::LookupOK then
                                PriceGroup2_G := CustomerPriceGroup_LT.Code;
                        end;
                    }
                    field(Currency1; Currency1_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Currency 1';
                        TableRelation = Currency;
                        ToolTip = 'Specifies the Currency 1.';
                    }
                    field(Currency2; Currency2_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Currency 2';
                        TableRelation = Currency;
                        ToolTip = 'Specifies the Currency 2.';
                    }
                    field(Level; Level_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Details';
                        OptionCaption = 'Item,Item Colour,Item Variant';
                        ToolTip = 'Specifies the Details.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Level_G: Option Item,"Item Colour","Item Variant";
        PriceGroup1_G: Code[10];
        PriceGroup2_G: Code[10];
        Currency2_G: Code[10];
        Currency1_G: Code[10];
        Date_G: Date;
}

