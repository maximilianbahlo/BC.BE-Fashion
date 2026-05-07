/// <summary>
/// [advice]
/// Modules: 
/// </summary>
codeunit 5079217 "BET FN Advice Import Info Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Advc Info Buffer MDE" = r,
                      tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Advice Line" = r,
                      tabledata "Item" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r;

    trigger OnRun()
    begin
        ShowAdviceInfo(true);
    end;

    /// <summary>
    /// CreateAndShowBufferForPurchaseOrdersAndAdvicesReturn.
    /// </summary>
    /// <param name="AdviceInformationBufferMDE_PT">Temporary VAR Record "BET FN Advc Info Buffer MDE".</param>
    /// <param name="ShowFilterPage_P">Boolean.</param>
    procedure CreateAndShowBufferForPurchaseOrdersAndAdvicesReturn(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE" temporary; ShowFilterPage_P: Boolean)
    var
        AdviceImpInformationsFilter_LP: Page "BET FN Advc Imp Info Filter";
        IsHandled: Boolean;
        BuyFromVendorNoFilter_L: Text;
        ExpectedReceiptDateFilter_L: Text;
        LocationFilter_L: Text;
    begin
        OnBeforeCreateAndShowBuffer(AdviceInformationBufferMDE_PT, ShowFilterPage_P, IsHandled);
        if IsHandled then
            exit;

        AdviceInformationBufferMDE_PT.DeleteAll();

        // Page öffnen um die Filter anzuzeigen...
        Clear(LocationFilter_L);
        Clear(ExpectedReceiptDateFilter_L);
        Clear(BuyFromVendorNoFilter_L);

        if ShowFilterPage_P then begin
            Clear(AdviceImpInformationsFilter_LP);
            AdviceImpInformationsFilter_LP.LookupMode(true);
            if not (AdviceImpInformationsFilter_LP.RunModal() = Action::LookupOK) then
                exit;

            AdviceImpInformationsFilter_LP.GetFiltersFormPage(LocationFilter_L, ExpectedReceiptDateFilter_L, BuyFromVendorNoFilter_L)
        end;

        // DS berechnen...
        CreateBufferForPurchaseOrdersAndAdvices(AdviceInformationBufferMDE_PT, true, true, BuyFromVendorNoFilter_L, LocationFilter_L, ExpectedReceiptDateFilter_L, true);

        // Page öffnen um die Filter anzuzeigen...
        Page.Run(Page::"BET FN Advc Imp Info Buffer", AdviceInformationBufferMDE_PT);
    end;

    /// <summary>
    /// OpenDocument.
    /// </summary>
    /// <param name="BETFNAdvcInfoBufferMDE">Temporary VAR Record "BET FN Advc Info Buffer MDE".</param>
    procedure OpenDocument(var BETFNAdvcInfoBufferMDE: Record "BET FN Advc Info Buffer MDE" temporary)
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseOrder: Page "Purchase Order";
    begin
        case BETFNAdvcInfoBufferMDE."Source Type" of
            Database::"Purchase Header":
                begin
                    PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, BETFNAdvcInfoBufferMDE."Source No.");
                    PurchaseOrder.SetRecord(PurchaseHeader_LT);
                    PurchaseOrder.RunModal();
                end;
            Database::"BET FN Advice Header":
                begin
                    AdviceHeader_LT.Get(BETFNAdvcInfoBufferMDE."Source No.");
                    Page.RunModal(Page::"BET FN Advice", AdviceHeader_LT);
                end;
        end;
    end;

    local procedure CreateAndShowBufferForPurchaseOrdersAndAdvices(ShowFilterPage: Boolean)
    var
        TempBETFNAdvcInfoBufferMDE: Record "BET FN Advc Info Buffer MDE" temporary;
    begin
        CreateAndShowBufferForPurchaseOrdersAndAdvicesReturn(TempBETFNAdvcInfoBufferMDE, ShowFilterPage);
    end;

    local procedure CreateBufferForPurchaseOrdersAndAdvices(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE"; TakePurchHeaders_P: Boolean; TakeAdviceHeaders_P: Boolean; BuyFromVendorNoFilter_P: Text; LocationFilter_P: Text; ExpectedReceiptDateFilter_P: Text; AskQuestion_P: Boolean)
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        PurchaseLine_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        AdviceHeaderwithOutstQty_LQ: Query "BET FN Advc Hdr W Outst Qty";
        AdviceLinewithOutstQty_LQ: Query "BET FN Advc Line W Outst Qty";
        PurchHeaderwithOutstQty_LQ: Query "BET FN Purch Hdr W Outst Qty";
        PurchLinewithOutstQty_LQ: Query "BET FN Purch Line W Outst Qty";
        NextCounter_L: Integer;
        CreateView_Qst: Label 'Should an overview of the expected warehouse receipts be calculated?';
        Get_Lbl: Label 'Get %1...', Comment = '%1: Purchase line table caption';
    begin
        // Überlegung anstatt der Repeat Until auf dem REcord dies auf ein Querry umzustellen --> dies ist performanter, jedoch können dann individuelle Filter des Anwenders nicht dynamisch auf den Query übernommen werden!!!

        if AskQuestion_P then
            if not ConfirmManagement.GetResponse(CreateView_Qst, false) then
                exit;

        if AdviceInformationBufferMDE_PT.IsTemporary() then
            AdviceInformationBufferMDE_PT.DeleteAll();


        if TakePurchHeaders_P then begin
            Clear(PurchHeaderwithOutstQty_LQ);
            PurchHeaderwithOutstQty_LQ.SetFilter(Buy_from_Vendor_No_Filter, BuyFromVendorNoFilter_P);
            PurchHeaderwithOutstQty_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            PurchHeaderwithOutstQty_LQ.SetFilter(Expected_Receipt_Date_Filter, ExpectedReceiptDateFilter_P);
            DialogMgt_LC.OpenQueryDialog(StrSubstNo(Get_Lbl, PurchaseLine_LT.TableCaption()));
            PurchHeaderwithOutstQty_LQ.Open();
            while PurchHeaderwithOutstQty_LQ.Read() do begin
                DialogMgt_LC.UpdateQueryDialogAsDonut(100);
                // Buffer für 1. Ebene der EK-Zeilen schreiben...
                CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                 Database::"Purchase Header",
                                 PurchHeaderwithOutstQty_LQ.Document_No,
                                 PurchHeaderwithOutstQty_LQ.Location_Code,
                                 '',
                                 PurchHeaderwithOutstQty_LQ.Expected_Receipt_Date,
                                 0,
                                 PurchHeaderwithOutstQty_LQ.Buy_from_Vendor_No,
                                 PurchHeaderwithOutstQty_LQ.Buy_from_Vendor_Name,
                                 PurchHeaderwithOutstQty_LQ.Buy_from_Country_Region_Code,
                                 PurchHeaderwithOutstQty_LQ.Order_Type_variable,
                                 PurchHeaderwithOutstQty_LQ.Purchaser_Code,
                                 PurchHeaderwithOutstQty_LQ.Shipping_Agent_Code,
                                 PurchHeaderwithOutstQty_LQ.Transport_Method,
                                 '',       // Artikel Nr.
                                 '',       // Farbe
                                 PurchHeaderwithOutstQty_LQ.Sum_Outstanding_Quantity);


                // Buffer für 2. Ebene der EK-Zeilen schreiben...
                Clear(PurchLinewithOutstQty_LQ);
                PurchLinewithOutstQty_LQ.SetRange(Document_Type_Filter, PurchHeaderwithOutstQty_LQ.Document_Type);
                PurchLinewithOutstQty_LQ.SetRange(Document_No_Filter, PurchHeaderwithOutstQty_LQ.Document_No);
                PurchLinewithOutstQty_LQ.SetRange(Type_Filter, PurchaseLine_LT.Type::Item);
                PurchLinewithOutstQty_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
                PurchLinewithOutstQty_LQ.Open();
                while PurchLinewithOutstQty_LQ.Read() do

                    CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                     Database::"Purchase Line",
                                     PurchLinewithOutstQty_LQ.Document_No,
                                     PurchLinewithOutstQty_LQ.Location_Code,
                                     '',
                                     PurchLinewithOutstQty_LQ.Expected_Receipt_Date,
                                     1,
                                     PurchLinewithOutstQty_LQ.Buy_from_Vendor_No,
                                     PurchLinewithOutstQty_LQ.Buy_from_Vendor_Name,
                                     PurchLinewithOutstQty_LQ.Buy_from_Country_Region_Code,
                                     PurchLinewithOutstQty_LQ.Order_Type_variable,
                                     PurchLinewithOutstQty_LQ.Purchaser_Code,
                                     PurchLinewithOutstQty_LQ.Shipping_Agent_Code,
                                     PurchLinewithOutstQty_LQ.Transport_Method,
                                     PurchLinewithOutstQty_LQ.No,
                                     PurchLinewithOutstQty_LQ.Colour,
                                     PurchLinewithOutstQty_LQ.Sum_Outstanding_Quantity);

            end;
            DialogMgt_LC.CloseQueryDialog();
        end;

        if TakeAdviceHeaders_P then begin
            Clear(AdviceHeaderwithOutstQty_LQ);
            AdviceHeaderwithOutstQty_LQ.SetFilter(Buy_from_Vendor_No_Filter, BuyFromVendorNoFilter_P);
            AdviceHeaderwithOutstQty_LQ.SetFilter(Target_Location_Code_Filter, LocationFilter_P);
            AdviceHeaderwithOutstQty_LQ.SetFilter(Expected_Receipt_Date_Filter, ExpectedReceiptDateFilter_P);
            DialogMgt_LC.OpenQueryDialog(StrSubstNo(Get_Lbl, AdviceLine_LT.TableCaption()));
            AdviceHeaderwithOutstQty_LQ.Open();
            while AdviceHeaderwithOutstQty_LQ.Read() do begin
                DialogMgt_LC.UpdateQueryDialogAsDonut(100);
                // Buffer für 1. Ebene der Avis-Zeilen schreiben...
                CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                 Database::"BET FN Advice Header",
                                 AdviceHeaderwithOutstQty_LQ.Document_No,
                                 AdviceHeaderwithOutstQty_LQ.Location_Code,
                                 AdviceHeaderwithOutstQty_LQ.Target_Location_Code,
                                 AdviceHeaderwithOutstQty_LQ.Expected_Receipt_Date,
                                 0,
                                 AdviceHeaderwithOutstQty_LQ.Buy_from_Vendor_No,
                                 AdviceHeaderwithOutstQty_LQ.Buy_from_Vendor_Name,
                                 '', //!! AdviceHeaderwithOutstQty_LQ.Buy_from_Country_Region_Code,
                                 AdviceHeaderwithOutstQty_LQ.Order_Type_variable,
                                 AdviceHeaderwithOutstQty_LQ.Purchaser_Code,
                                 '', //!!AdviceHeaderwithOutstQty_LQ.Shipping_Agent_Code,
                                 AdviceHeaderwithOutstQty_LQ.Transport_Method,
                                 '',       // Artikel Nr.
                                 '',       // Farbe
                                 AdviceHeaderwithOutstQty_LQ.Sum_Outstanding_Quantity);

                // Zusätzliche Eigenschaften
                FillBufferLineAdviceFields(AdviceInformationBufferMDE_PT,
                                           AdviceHeaderwithOutstQty_LQ.Transport_Reference,
                                           AdviceHeaderwithOutstQty_LQ.Est_Time_of_Departure_ETD,
                                           AdviceHeaderwithOutstQty_LQ.Port_of_Departure,
                                           AdviceHeaderwithOutstQty_LQ.Port_of_Arrival,
                                           AdviceHeaderwithOutstQty_LQ.Estimated_Time_of_Arrival_ETA,
                                           AdviceHeaderwithOutstQty_LQ.Bill_of_Lading_No,
                                           AdviceHeaderwithOutstQty_LQ.Container_No,
                                           AdviceHeaderwithOutstQty_LQ.No_of_Boxes,
                                           AdviceHeaderwithOutstQty_LQ.Type_of_shipment,
                                           AdviceHeaderwithOutstQty_LQ.Unit_Volume,
                                           AdviceHeaderwithOutstQty_LQ.Weight,
                                           AdviceHeaderwithOutstQty_LQ.Customs_Registration_No,
                                           AdviceHeaderwithOutstQty_LQ.Container_Type);

                Clear(AdviceLinewithOutstQty_LQ);
                AdviceLinewithOutstQty_LQ.SetRange(Document_No_Filter, AdviceHeaderwithOutstQty_LQ.Document_No);
                AdviceLinewithOutstQty_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
                AdviceLinewithOutstQty_LQ.Open();
                while AdviceLinewithOutstQty_LQ.Read() do begin
                    // Buffer für 2. Ebene der Avis-Zeilen schreiben...
                    CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                     Database::"BET FN Advice Line",
                                     AdviceLinewithOutstQty_LQ.Document_No,
                                     AdviceLinewithOutstQty_LQ.Location_Code,
                                     AdviceLinewithOutstQty_LQ.Target_Location_Code,
                                     AdviceLinewithOutstQty_LQ.Expected_Receipt_Date,
                                     1,
                                     AdviceLinewithOutstQty_LQ.Buy_from_Vendor_No,
                                     AdviceLinewithOutstQty_LQ.Buy_from_Vendor_Name,
                                     '', //!! AdviceLinewithOutstQty_LQ.Buy_from_Country_Region_Code,
                                     AdviceLinewithOutstQty_LQ.Order_Type_variable,
                                     AdviceLinewithOutstQty_LQ.Purchaser_Code,
                                     '', //!! AdviceLinewithOutstQty_LQ.Shipping_Agent_Code,
                                     AdviceLinewithOutstQty_LQ.Transport_Method,
                                     AdviceLinewithOutstQty_LQ.Item_No,
                                     AdviceLinewithOutstQty_LQ.Colour,
                                     AdviceLinewithOutstQty_LQ.Sum_Outstanding_Quantity);

                    // Zusätzliche Eigenschaften
                    FillBufferLineAdviceFields(AdviceInformationBufferMDE_PT,
                                               AdviceLinewithOutstQty_LQ.Transport_Reference,
                                               AdviceLinewithOutstQty_LQ.Est_Time_of_Departure_ETD,
                                               AdviceLinewithOutstQty_LQ.Port_of_Departure,
                                               AdviceLinewithOutstQty_LQ.Port_of_Arrival,
                                               AdviceLinewithOutstQty_LQ.Estimated_Time_of_Arrival_ETA,
                                               AdviceLinewithOutstQty_LQ.Bill_of_Lading_No,
                                               AdviceLinewithOutstQty_LQ.Container_No,
                                               AdviceLinewithOutstQty_LQ.No_of_Boxes,
                                               AdviceLinewithOutstQty_LQ.Type_of_shipment,
                                               AdviceLinewithOutstQty_LQ.Unit_Volume,
                                               AdviceLinewithOutstQty_LQ.Weight,
                                               AdviceLinewithOutstQty_LQ.Customs_Registration_No,
                                               AdviceLinewithOutstQty_LQ.Container_Type);

                end;
            end;
            DialogMgt_LC.CloseQueryDialog();
        end;
    end;

    local procedure CreateBufferLine(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE"; var NextCounter_P: Integer; SourceType_P: Integer; SourceNo_P: Code[20]; LocationCode_P: Code[10]; TargetLocationCode_P: Code[10]; ExpectedReceiptDate_P: Date; Indentation_P: Integer; BuyFromVendorNo_P: Code[20]; BuyFromVendorName_P: Text[50]; BuyfromCountryRegionCode_P: Code[10]; OrderTypeVariable_P: Code[80]; PurchaserCode_P: Code[10]; ShippingAgent_P: Code[10]; TransportMethod_P: Code[10]; ItemNo_P: Code[20]; Colour_P: Code[35]; OustandingQuantity_P: Decimal)
    var
        Item_LT: Record Item;
        i: Integer;
    begin
        // Zeile für Beleg / Erw. WE Datum erstellen....
        AdviceInformationBufferMDE_PT.Reset();
        AdviceInformationBufferMDE_PT.Init();
        NextCounter_P += 10000;
        AdviceInformationBufferMDE_PT."Entry No." := NextCounter_P;
        AdviceInformationBufferMDE_PT."Source Type" := SourceType_P;
        AdviceInformationBufferMDE_PT."Source No." := SourceNo_P;
        AdviceInformationBufferMDE_PT."Location Code" := LocationCode_P;
        AdviceInformationBufferMDE_PT."Target Location Code" := TargetLocationCode_P;
        AdviceInformationBufferMDE_PT."Expected Receipt Date" := ExpectedReceiptDate_P;
        AdviceInformationBufferMDE_PT.Identation := Indentation_P;

        AdviceInformationBufferMDE_PT."Buy-from Vendor No." := BuyFromVendorNo_P;
        AdviceInformationBufferMDE_PT."Buy-from Vendor Name" := BuyFromVendorName_P;
        AdviceInformationBufferMDE_PT."Buy-from Country/Region Code" := BuyfromCountryRegionCode_P;
        AdviceInformationBufferMDE_PT."Purchaser Code" := PurchaserCode_P;
        AdviceInformationBufferMDE_PT."Shipping Agent Code" := ShippingAgent_P;
        AdviceInformationBufferMDE_PT."Order Type (variable)" := OrderTypeVariable_P;
        AdviceInformationBufferMDE_PT."Transport Method" := TransportMethod_P;

        AdviceInformationBufferMDE_PT.Validate("Item No.", ItemNo_P);
        if (ItemNo_P <> '') and Item_LT.Get(ItemNo_P) then begin
            AdviceInformationBufferMDE_PT."Item Category Code" := Item_LT."Item Category Code";
            AdviceInformationBufferMDE_PT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
            AdviceInformationBufferMDE_PT.Division := Item_LT."BET FN Division";
        end;

        AdviceInformationBufferMDE_PT.Validate(Colour, Colour_P);
        AdviceInformationBufferMDE_PT.Quantity := OustandingQuantity_P;
        AdviceInformationBufferMDE_PT.CalcFields("Source Type Description Int.");
        if Indentation_P > 0 then
            for i := 1 to Indentation_P do
                AdviceInformationBufferMDE_PT."Source Type Description" += '   ';

        AdviceInformationBufferMDE_PT."Source Type Description" += AdviceInformationBufferMDE_PT."Source Type Description Int.";
        AdviceInformationBufferMDE_PT.Insert();
    end;

    local procedure FillBufferLineAdviceFields(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE"; TransportReference_P: Text[30]; EstTimeofDepartureETD_P: Date; PortofDeparture_P: Code[10]; PortofArrival_P: Code[10]; EstimatedTimeofArrivalETA_P: Date; BillofLadingNo_P: Code[20]; ContainerNo_P: Code[20]; NoofBoxes_P: Integer; Typeofshipment_P: Enum "BET FN Whse Rcpt Type of Shpt."; UnitVolume_P: Decimal; Weight_P: Decimal; CustomsRegistrationNo_P: Text[30]; ContainerType_P: Code[20])
    begin
        AdviceInformationBufferMDE_PT."Transport Reference" := TransportReference_P;
        AdviceInformationBufferMDE_PT."Est. Time of Departure ETD" := EstTimeofDepartureETD_P;
        AdviceInformationBufferMDE_PT."Port of Departure" := PortofDeparture_P;
        AdviceInformationBufferMDE_PT."Port of Arrival" := PortofArrival_P;
        AdviceInformationBufferMDE_PT."Estimated Time of Arrival ETA" := EstimatedTimeofArrivalETA_P;
        AdviceInformationBufferMDE_PT."Bill of Lading No." := BillofLadingNo_P;
        AdviceInformationBufferMDE_PT."Container No." := ContainerNo_P;
        AdviceInformationBufferMDE_PT."No. of Boxes" := NoofBoxes_P;
        AdviceInformationBufferMDE_PT."Type of shipment" := Typeofshipment_P;
        AdviceInformationBufferMDE_PT."Unit Volume" := UnitVolume_P;
        AdviceInformationBufferMDE_PT.Weight := Weight_P;
        AdviceInformationBufferMDE_PT."Customs Registration No." := CustomsRegistrationNo_P;
        AdviceInformationBufferMDE_PT."Container Type 2" := ContainerType_P;
        AdviceInformationBufferMDE_PT.Modify();
    end;

    local procedure ShowAdviceInfo(ShowFilterPage_P: Boolean)
    begin
        CreateAndShowBufferForPurchaseOrdersAndAdvices(ShowFilterPage_P);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateAndShowBuffer(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE" temporary; ShowFilterPage_P: Boolean; var IsHandled: Boolean)
    begin
    end;
}