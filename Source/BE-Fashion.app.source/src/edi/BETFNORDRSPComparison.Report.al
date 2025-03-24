/// <summary>
/// [edi]
/// Modules: 
/// </summary>
report 5079453 "BET FN ORDRSP Comparison"
{
    ApplicationArea = All;
    Extensible = true;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ORDRSPComparison.rdlc';
    Caption = 'ORDRSP Comparison';
    ObsoleteState = Pending;
    ObsoleteReason = '#37237 Pending - no longer needed';
    ObsoleteTag = '25.5';

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(Order));
            RequestFilterFields = "No.";
            column(USERID; UserId())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(Sortierung___________CURRENTKEY; 'Sortierung ' + ': ' + CurrentKey())
            {
            }
            column(TABLENAME; TableName())
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(FehlerText; FehlerText)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Purchase_Line__EAN_Code_Caption; "Purchase Line".FieldCaption("BET FN EAN Code"))
            {
            }
            column(Qty__OrderlineCaption; Qty__OrderlineCaptionLbl)
            {
            }
            column(Purchase_Line_DescriptionCaption; "Purchase Line".FieldCaption(Description))
            {
            }
            column(expect__Rec__DateCaption; expect__Rec__DateCaptionLbl)
            {
            }
            column(Purchase_Line__No__Caption; "Purchase Line".FieldCaption("No."))
            {
            }
            column(Qty__ORDRSPCaption; Qty__ORDRSPCaptionLbl)
            {
            }
            column(Purchase_Line__Line_No__Caption; "Purchase Line".FieldCaption("Line No."))
            {
            }
            column(Unit_CostCaption; Unit_CostCaptionLbl)
            {
            }
            column(Curr_encyCaption; Curr_encyCaptionLbl)
            {
            }
            column(Net_PriceCaption; Net_PriceCaptionLbl)
            {
            }
            column(Vendor_item_No_Caption; Vendor_item_No_CaptionLbl)
            {
            }
            column(Purchase_Header_Document_Type; "Document Type")
            {
            }
            column(Purchase_Header_No_; "No.")
            {
            }
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                column(Purchase_Line__No__; "No.")
                {
                }
                column(Purchase_Line__Expected_Receipt_Date_; "Expected Receipt Date")
                {
                }
                column(Purchase_Line_Description; Description)
                {
                }
                column(Purchase_Line_Quantity; Quantity)
                {
                }
                column(Purchase_Line__EAN_Code_; "BET FN EAN Code")
                {
                }
                column(gesMenge; gesMenge)
                {
                }
                column(Purchase_Line__Line_No__; "Line No.")
                {
                }
                column(Purchase_Line__Unit_Cost__LCY__; "Unit Cost (LCY)")
                {
                }
                column(Purchase_Line__Currency_Code_; "Currency Code")
                {
                }
                column(BTEORDRSP__Net_Price__internal__; BTEORDRSP."Net Price (internal)")
                {
                }
                column(Purchase_Line__Vendor_Item_No__; "Vendor Item No.")
                {
                }
                column(Purchase_Line_Document_Type; "Document Type")
                {
                }
                column(Purchase_Line_Document_No_; "Document No.")
                {
                }
                column(Purchase_Line_Colour; "BET FN Colour")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Clear(gesMenge);
                    BTEORDRSP.SetRange(EAN, "BET FN EAN Code");
                    if BTEORDRSP.Find('-') then
                        repeat
                            Clear(tempdec);
                            Evaluate(tempdec, BTEORDRSP."Order Quantity");
                            gesMenge += tempdec;
                        until BTEORDRSP.Next() = 0;
                end;

                trigger OnPreDataItem()
                begin
                    BTEORDRSP.Reset();
                    BTEORDRSP.SetRange("Document No.", BTEORDRSPHeaderGlob."No.");
                end;
            }
        }
        dataitem("IN ORDRSP Line"; "BET FN IN ORDRSP Line")
        {
            DataItemTableView = sorting("Document No.", "Line No.");
            column(USERID_Control1000000083; UserId())
            {
            }
            column(Sortierung___________CURRENTKEY_Control1000000084; 'Sortierung ' + ': ' + CurrentKey())
            {
            }
            column(TABLENAME_Control1000000087; TableName())
            {
            }
            column(COMPANYNAME_Control1000000088; CompanyName())
            {
            }
            column(FORMAT_TODAY_0_4__Control1000000090; Format(Today(), 0, 4))
            {
            }
            column(IN_ORDRSP_Line_EAN; EAN)
            {
            }
            column(IN_ORDRSP_Line__Position_No__; "Position No.")
            {
            }
            column(IN_ORDRSP_Line__Order_Quantity_; "Order Quantity")
            {
            }
            column(IN_ORDRSP_Line__Item_Description_; "Item Description")
            {
            }
            column(IN_ORDRSP_Line__Net_Price__internal__; "Net Price (internal)")
            {
            }
            column(IN_ORDRSP_Line__Currency_Code_; "Currency Code")
            {
            }
            column(IN_ORDRSP_Line__Shipment_Date_to_; "Shipment Date to")
            {
            }
            column(IN_ORDRSP_Line__Vendor_Item_No__; "Vendor Item No.")
            {
            }
            column(IN_ORDRSP_Line__Customer_Item_No__; "Customer Item No.")
            {
            }
            column(Only_in_ORDRSPCaption; Only_in_ORDRSPCaptionLbl)
            {
            }
            column(Curr_encyCaption_Control1000000064; Curr_encyCaption_Control1000000064Lbl)
            {
            }
            column(Net_PriceCaption_Control1000000066; Net_PriceCaption_Control1000000066Lbl)
            {
            }
            column(Qty__ORDRSPCaption_Control1000000068; Qty__ORDRSPCaption_Control1000000068Lbl)
            {
            }
            column(Qty__OrderlineCaption_Control1000000071; Qty__OrderlineCaption_Control1000000071Lbl)
            {
            }
            column(DescriptionCaption; DescriptionCaptionLbl)
            {
            }
            column(Rec__Date_toCaption; Rec__Date_toCaptionLbl)
            {
            }
            column(EANCaption; EANCaptionLbl)
            {
            }
            column(Vendor_item_No_Caption_Control1000000079; Vendor_item_No_Caption_Control1000000079Lbl)
            {
            }
            column(PositionCaption; PositionCaptionLbl)
            {
            }
            column(CurrReport_PAGENO_Control1000000085Caption; CurrReport_PAGENO_Control1000000085CaptionLbl)
            {
            }
            column(IN_ORDRSP_Line__Customer_Item_No__Caption; FieldCaption("Customer Item No."))
            {
            }
            column(IN_ORDRSP_Line_Document_No_; "Document No.")
            {
            }
            column(IN_ORDRSP_Line_Line_No_; "Line No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Clear(anzeigen);
                OrderzeileGlob.SetRange("BET FN EAN Code", EAN);
                if not OrderzeileGlob.Find('-') then
                    anzeigen := true;
            end;

            trigger OnPreDataItem()
            begin
                SetRange("IN ORDRSP Line"."Document No.", BTEORDRSPHeaderGlob."No.");

                OrderzeileGlob.Reset();
                OrderzeileGlob.SetRange("Document Type", "Purchase Header"."Document Type");
                OrderzeileGlob.SetRange("Document No.", "Purchase Header"."No.");
            end;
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

    labels
    {
    }

    var
        BTEORDRSPHeaderGlob: Record "BET FN IN ORDRSP Header";
        BTEORDRSP: Record "BET FN IN ORDRSP Line";
        OrderzeileGlob: Record "Purchase Line";
        anzeigen: Boolean;
        tempdec: Decimal;
        gesMenge: Integer;
        Curr_encyCaption_Control1000000064Lbl: Label 'Curr ency';
        Curr_encyCaptionLbl: Label 'Curr ency';
        CurrReport_PAGENO_Control1000000085CaptionLbl: Label 'Page';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        DescriptionCaptionLbl: Label 'Description';
        EANCaptionLbl: Label 'EAN';
        expect__Rec__DateCaptionLbl: Label 'expect. Rec.-Date';
        Net_PriceCaption_Control1000000066Lbl: Label 'Net Price';
        Net_PriceCaptionLbl: Label 'Net Price';
        Only_in_ORDRSPCaptionLbl: Label 'Only in ORDRSP';
        PositionCaptionLbl: Label 'Position';
        Qty__OrderlineCaption_Control1000000071Lbl: Label 'Qty. Orderline';
        Qty__OrderlineCaptionLbl: Label 'Qty. Orderline';
        Qty__ORDRSPCaption_Control1000000068Lbl: Label 'Qty. ORDRSP';
        Qty__ORDRSPCaptionLbl: Label 'Qty. ORDRSP';
        Rec__Date_toCaptionLbl: Label 'Rec.-Date to';
        Unit_CostCaptionLbl: Label 'Unit Cost';
        Vendor_item_No_Caption_Control1000000079Lbl: Label 'Vendor Item No.';
        Vendor_item_No_CaptionLbl: Label 'Vendor Item No.';
        FehlerText: Text[200];

    procedure UebergibORDRSPHeader(BTEORDRSPHeader: Record "BET FN IN ORDRSP Header")
    begin
        BTEORDRSPHeaderGlob := BTEORDRSPHeader;
    end;
}