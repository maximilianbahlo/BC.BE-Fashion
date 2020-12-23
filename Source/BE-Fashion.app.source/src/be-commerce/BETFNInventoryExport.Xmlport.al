/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
xmlport 5407543 "BET FN Inventory Export"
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
                        textelement(inventory_g)
                        {
                            MaxOccurs = Once;
                            XmlName = 'inventory';
                        }

                        trigger OnAfterGetRecord()
                        begin
                            Inventory_G := Format(GetInventory(WebshopItemSelectionVariant), 0, '<Precision,0:0><Standard Format,1>');
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
                    WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
                begin
                    DialogMgt_GC.UpdateDialog(0);
                    WebshopItemSelectionVariant_LT.Reset();
                    WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", "Webshop Item Selection"."Webshop Channel Code");
                    WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                    WebshopItemSelectionVariant_LT.SetRange("Source Code 1", "Webshop Item Selection"."Source Code 1");
                    WebshopItemSelectionVariant_LT.SetFilter("First Released Date", '<>%1', 0D);
                    if WebshopItemSelectionVariant_LT.IsEmpty() then
                        currXMLport.Skip();

                    if CallFromWebservice_G then begin
                        WebshopItemSelectionItem_LT.Get("Webshop Item Selection"."Webshop Channel Code",
                                                        "Webshop Item Selection"."Source Type",
                                                        "Webshop Item Selection"."Source Code 1",
                                                        "Webshop Item Selection"."Source Code 2",
                                                        "Webshop Item Selection"."Source Code 3");
                        WebshopItemSelectionItem_LT."Inventory Sent to Webshop" := true;
                        WebshopItemSelectionItem_LT.Modify();
                    end;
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
        }

        actions
        {
        }
    }

    trigger OnPostXmlPort()
    begin
        //if not "Webshop Item Selection".IsEmpty() then begin
        //  "Webshop Item Selection".ModifyAll("Inventory Sent to Webshop",TRUE);
        //end;
        WebshopMgt_GC.FinishWebshopEventJournalEntry(WebshopEventJournal_GT, false, '');
        DialogMgt_GC.CloseDialog();
    end;

    trigger OnPreXmlPort()
    begin
        Clear(WebshopEventJournal_GT);
        WebshopMgt_GC.CreateWebshopEventJournalEntry(WebshopEventJournal_GT, false, 6, Xmlport::"BET FN Inventory Export", WebshopChannel_G);
    end;

    var
        WebshopEventJournal_GT: Record "BET FN WS Event Journal";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";
        WebshopChannel_G: Code[10];
        AvailabilityFromContainer_G: Boolean;
        CallFromWebservice_G: Boolean;

    [Scope('OnPrem')]
    procedure SetWebshopChannel(WebshopChannel_P: Code[10])
    begin
        WebshopChannel_G := WebshopChannel_P;
    end;

    [Scope('OnPrem')]
    procedure GetInventory(var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"): Decimal
    var
        ItemVariant_LT: Record "Item Variant";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        Availability_L: Decimal;
    begin
        ItemVariant_LT.Get(WebshopItemSelectionVariant_PT."Source Code 1", WebshopItemSelectionVariant_PT."Source Code 2");
        // BEDAV [be-commerce] CW 23.01.15 ...
        Availability_L := WebshopMgt_LC.GetWebshopAvailabilityByItemVariant(ItemVariant_LT, '', WebshopItemSelectionVariant_PT."Webshop Channel Code", AvailabilityFromContainer_G);
        //statt:
        /*
        IF AvailabilityFromContainer_G then begin
          Availability_L := WebshopMgt_LC.GetWebshopAvailabilityByItemVariantContainer(WebshopChannel_G,ItemVariant_LT);
        end else begin
          Availability_L := WebshopMgt_LC.GetWebshopAvailabilityByItemVariant(ItemVariant_LT,'',WebshopItemSelectionVariant_PT."Webshop Channel Code");
        end;
        */
        // ... BEDAV [be-commerce] CW 23.01.15

        exit(Availability_L);

    end;

    [Scope('OnPrem')]
    procedure SetAvailabilityFromContainer(AvailabilityFromContainer_P: Boolean)
    begin
        AvailabilityFromContainer_G := AvailabilityFromContainer_P;
    end;

    [Scope('OnPrem')]
    procedure SetCalledFromWebservice(CallFromWebservice_P: Boolean)
    begin
        //BEDAV SF 27.04.15
        CallFromWebservice_G := CallFromWebservice_P;
    end;
}

