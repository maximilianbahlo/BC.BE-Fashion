/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407554 "BET FN Branch Inventory Export"
{
    // Fashion [be-commerce]

    Caption = 'Inventory Export';
    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(items)
        {
            MaxOccurs = Once;
            tableelement("Webshop Item Selection"; "BET FN WS Item Selection")
            {
                MinOccurs = Zero;
                RequestFilterFields = "Source Code 1";
                XmlName = 'item';
                SourceTableView = SORTING("Webshop Item", "Inventory Sent to Webshop", "Last Stock Change at") WHERE("Webshop Item" = CONST(true), "Source Type" = CONST(27));
                fieldattribute(no; "Webshop Item Selection"."Item No.")
                {
                }
                textelement(itemVariants)
                {
                    MaxOccurs = Once;
                    tableelement(webshopitemselectionvariant; "BET FN WS Item Selection")
                    {
                        LinkFields = "Webshop Channel Code" = FIELD("Webshop Channel Code"), "Source Code 1" = FIELD("Source Code 1");
                        LinkTable = "Webshop Item Selection";
                        MinOccurs = Zero;
                        XmlName = 'itemVariant';
                        SourceTableView = SORTING("Webshop Channel Code", "Source Type", "Source Code 1", "Source Code 2", "Source Code 3") WHERE("Source Type" = CONST(5401), "First Released Date" = FILTER(<> 0D));
                        fieldattribute(code; WebshopItemSelectionVariant."Variant Code")
                        {
                        }
                        fieldelement(sizeRun; WebshopItemSelectionVariant."Size Run")
                        {
                        }
                        fieldelement(size; WebshopItemSelectionVariant.Size)
                        {
                        }
                        fieldelement(colour; WebshopItemSelectionVariant.Colour)
                        {
                            MaxOccurs = Once;
                        }
                        textelement(locations)
                        {
                            tableelement(Location; Location)
                            {
                                XmlName = 'location';
                                fieldattribute(Code; Location.Code)
                                {
                                }
                                textelement(inventory_g)
                                {
                                    MaxOccurs = Once;
                                    XmlName = 'inventory';
                                }
                                textelement(calculationtimestamp_g)
                                {
                                    XmlName = 'calculationTimeStamp';
                                }

                                trigger OnAfterGetRecord()
                                begin
                                    GetInventory(WebshopItemSelectionVariant, Location.Code, Availability_G, TimeStamp_G);
                                    Inventory_G := Format(Availability_G, 0, '<Precision,0:0><Standard Format,1>');
                                    CalculationTimeStamp_G := Format(TimeStamp_G, 0, '<Standard Format,3>');
                                end;

                                trigger OnPreXmlItem()
                                begin
                                    if LocationFilter_G <> '' then begin
                                        Location.SetFilter(Code, LocationFilter_G);
                                    end else begin
                                        Location.SetRange(Code, '');
                                    end;
                                end;
                            }
                        }
                    }
                }

                trigger OnAfterGetRecord()
                var
                    WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
                begin
                    DialogMgt_GC.UpdateDialog(0);
                    WebshopItemSelectionVariant_LT.Reset();
                    WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", "Webshop Item Selection"."Webshop Channel Code");
                    WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                    WebshopItemSelectionVariant_LT.SetRange("Source Code 1", "Webshop Item Selection"."Source Code 1");
                    WebshopItemSelectionVariant_LT.SetFilter("First Released Date", '<>%1', 0D);
                    if WebshopItemSelectionVariant_LT.IsEmpty() then
                        currXMLport.Skip();
                end;

                trigger OnPreXmlItem()
                var
                    ExportInventoriesTxt: Label 'Export Inventories';
                begin
                    WebshopEventJournal_GT.Filter := "Webshop Item Selection".GetFilters();
                    DialogMgt_GC.OpenDialog("Webshop Item Selection".Count(), ExportInventoriesTxt);
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Webshop Channel"; WebshopChannel_G)
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                }
            }
        }

        actions
        {
        }
    }

    trigger OnPostXmlPort()
    begin
        WebshopMgt_GC.FinishWebshopEventJournalEntry(WebshopEventJournal_GT, false, '');
        DialogMgt_GC.CloseDialog();
    end;

    trigger OnPreXmlPort()
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Branch Inventory Export", WebshopChannel_G);
        WebshopChannel_LT.Get(WebshopChannel_G);
        if WebshopChannel_LT."Loc. Group Branch Inventory" <> '' then begin
            LocationGroup_GT.Get(WebshopChannel_LT."Loc. Group Branch Inventory");
            LocationFilter_G := LocationGroup_GT.GetLocationFilter(LocationGroup_GT.Code, CompanyName());
            Location.SetFilter(Code, LocationFilter_G);
        end else begin
            Location.SetRange(Code, '');
        end;
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        LocationGroup_GT: Record "BET FN Location Group";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        WebshopChannel_G: Code[10];
        AvailabilityFromContainer_G: Boolean;
        Availability_G: Decimal;
        TimeStamp_G: DateTime;
        LocationFilter_G: Text[250];

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[10])
    begin
        WebshopChannel_G := WebshopChannel_P;
    end;

    [Scope('OnPrem')]
    procedure GetInventory(var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; LocationCode_P: Code[10]; var Avilability_P: Decimal; var TimeStamp_P: DateTime): Decimal
    var
        ItemVariant_LT: Record "Item Variant";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        ItemVariant_LT.Get(WebshopItemSelectionVariant_PT."Source Code 1", WebshopItemSelectionVariant_PT."Source Code 2");
        WebshopMgt_LC.GetWebshopBranchAvailabilityByItemVariant(ItemVariant_LT, LocationGroup_GT.Code, LocationCode_P, WebshopChannel_G, AvailabilityFromContainer_G, Avilability_P, TimeStamp_P);
    end;

    [Scope('OnPrem')]
    procedure SetAvailabilityFromContainer(AvailabilityFromContainer_P: Boolean)
    begin
        AvailabilityFromContainer_G := AvailabilityFromContainer_P;
    end;
}

