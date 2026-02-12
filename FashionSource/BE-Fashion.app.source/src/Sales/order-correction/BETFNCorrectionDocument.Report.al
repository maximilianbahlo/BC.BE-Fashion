/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
report 5079261 "BET FN Correction Document"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/CorrectionDocument.rdlc';
    Caption = 'Correction Document';
    Extensible = true;
    Permissions = tabledata "Company Information" = r,
                    tabledata "BET FN Order Correction Header" = r,
                    tabledata "BET FN Order Correction Line" = r;

    dataset
    {
        dataitem("Order Correction Header"; "BET FN Order Correction Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            column(CompanyInfo_GT__Bank_Account_No__; CompanyInfo_GT."Bank Account No.")
            {
            }
            column(CompanyInfo_GT__Bank_Name_; CompanyInfo_GT."Bank Name")
            {
            }
            column(CompanyInfo_GT__Giro_No__; CompanyInfo_GT."Giro No.")
            {
            }
            column(CompanyInfo_GT__Registration_No__; CompanyInfo_GT."Registration No.")
            {
            }
            column(CompanyInfo_GT__VAT_Registration_No__; CompanyInfo_GT."VAT Registration No.")
            {
            }
            column(CompanyInfo_GT__Fax_No__; CompanyInfo_GT."Fax No.")
            {
            }
            column(CompanyInfo_GT__Phone_No__; CompanyInfo_GT."Phone No.")
            {
            }
            column(CompanyAddr_G_6_; CompanyAddr_G[6])
            {
            }
            column(CompanyAddr_G_5_; CompanyAddr_G[5])
            {
            }
            column(CompanyAddr_G_4_; CompanyAddr_G[4])
            {
            }
            column(CompanyAddr_G_3_; CompanyAddr_G[3])
            {
            }
            column(CompanyAddr_G_2_; CompanyAddr_G[2])
            {
            }
            column(CompanyAddr_G_1_; CompanyAddr_G[1])
            {
            }
            column(Text5079200_G; Text5079200_G)
            {
            }
            column(Text5079201_G; Text5079201_G)
            {
            }
            column(Text5079200_G_Control1117300054; Text5079200_G)
            {
            }
            column(Text5079201_G_Control1117300001; Text5079201_G)
            {
            }
            column(Text5079200_G_Control1117300055; Text5079200_G)
            {
            }
            column(Text5079201_G_Control1117300000; Text5079201_G)
            {
            }
            column(Text5079200_G_Control1117300070; Text5079200_G)
            {
            }
            column(CompanyInfo_GT__Bank_Account_No__Caption; CompanyInfo_GT__Bank_Account_No__CaptionLbl)
            {
            }
            column(CompanyInfo_GT__Bank_Name_Caption; CompanyInfo_GT__Bank_Name_CaptionLbl)
            {
            }
            column(CompanyInfo_GT__Giro_No__Caption; CompanyInfo_GT__Giro_No__CaptionLbl)
            {
            }
            column(CompanyInfo_GT__Registration_No__Caption; CompanyInfo_GT__Registration_No__CaptionLbl)
            {
            }
            column(CompanyInfo_GT__VAT_Registration_No__Caption; CompanyInfo_GT__VAT_Registration_No__CaptionLbl)
            {
            }
            column(CompanyInfo_GT__Fax_No__Caption; CompanyInfo_GT__Fax_No__CaptionLbl)
            {
            }
            column(CompanyInfo_GT__Phone_No__Caption; CompanyInfo_GT__Phone_No__CaptionLbl)
            {
            }
            column(Order_Correction_Line__Substitute_Size_Run_Caption; "Order Correction Line".FieldCaption("Substitute Size Run"))
            {
            }
            column(Order_Correction_Line__Substitute_Size_Caption; "Order Correction Line".FieldCaption("Substitute Size"))
            {
            }
            column(Order_Correction_Line__Substitute_Colour_Caption; "Order Correction Line".FieldCaption("Substitute Colour"))
            {
            }
            column(Order_Correction_Line__Substitute_Item_No__Caption; "Order Correction Line".FieldCaption("Substitute Item No."))
            {
            }
            column(Order_Correction_Line_SizeCaption; "Order Correction Line".FieldCaption(Size))
            {
            }
            column(Order_Correction_Line__Size_Run_Caption; "Order Correction Line".FieldCaption("Size Run"))
            {
            }
            column(Order_Correction_Line_ColourCaption; "Order Correction Line".FieldCaption(Colour))
            {
            }
            column(Artikelnr_Caption; Artikelnr_CaptionLbl)
            {
            }
            column(Order_Correction_Line_Size_Control1117300062Caption; "Order Correction Line".FieldCaption(Size))
            {
            }
            column(Order_Correction_Line__Size_Run__Control1117300060Caption; "Order Correction Line".FieldCaption("Size Run"))
            {
            }
            column(Order_Correction_Line_Colour_Control1117300058Caption; "Order Correction Line".FieldCaption(Colour))
            {
            }
            column(Artikelnr_Caption_Control1117300057; Artikelnr_Caption_Control1117300057Lbl)
            {
            }
            column(Order_Correction_Line__Shipment_Date_Caption; "Order Correction Line".FieldCaption("New Shipment Date"))
            {
            }
            column(Order_Correction_Line__New_Shipment_Date_Caption; "Order Correction Line".FieldCaption("New Shipment Date"))
            {
            }
            column(Order_Correction_Line_Size_Control1117300078Caption; "Order Correction Line".FieldCaption(Size))
            {
            }
            column(Order_Correction_Line__Size_Run__Control1117300076Caption; "Order Correction Line".FieldCaption("Size Run"))
            {
            }
            column(Order_Correction_Line_Colour_Control1117300074Caption; "Order Correction Line".FieldCaption(Colour))
            {
            }
            column(Artikelnr_Caption_Control1117300073; Artikelnr_Caption_Control1117300073Lbl)
            {
            }
            column(Order_Correction_Header_No_; "No.")
            {
            }
            dataitem("Order Correction Line"; "BET FN Order Correction Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");
                column(Order_Correction_Line__Substitute_Size_; "Substitute Size")
                {
                }
                column(Order_Correction_Line__Substitute_Size_Run_; "Substitute Size Run")
                {
                }
                column(Order_Correction_Line__Substitute_Colour_; "Substitute Colour")
                {
                }
                column(Order_Correction_Line__Substitute_Item_No__; "Substitute Item No.")
                {
                }
                column(Order_Correction_Line_Size; Size)
                {
                }
                column(Order_Correction_Line__Size_Run_; "Size Run")
                {
                }
                column(Order_Correction_Line_Colour; Colour)
                {
                }
                column(Order_Correction_Line__Item_No__; "Item No.")
                {
                }
                column(Order_Correction_Line_Size_Control1117300062; Size)
                {
                }
                column(Order_Correction_Line__Size_Run__Control1117300060; "Size Run")
                {
                }
                column(Order_Correction_Line_Colour_Control1117300058; Colour)
                {
                }
                column(Order_Correction_Line__Item_No___Control1117300056; "Item No.")
                {
                }
                column(Order_Correction_Line__New_Shipment_Date_; "New Shipment Date")
                {
                }
                column(Order_Correction_Line__Shipment_Date_; "New Shipment Date")
                {
                }
                column(Order_Correction_Line_Size_Control1117300078; Size)
                {
                }
                column(Order_Correction_Line__Size_Run__Control1117300076; "Size Run")
                {
                }
                column(Order_Correction_Line_Colour_Control1117300074; Colour)
                {
                }
                column(Order_Correction_Line__Item_No___Control1117300072; "Item No.")
                {
                }
                column(Order_Correction_Line_Document_No_; "Document No.")
                {
                }
                column(Order_Correction_Line_Line_No_; "Line No.")
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(Language; Language_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Language';
                        TableRelation = Language;
                        ToolTip = 'Specifies the Language.';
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

    trigger OnPreReport()
    var
        Language_LC: Codeunit Language;
    begin
        CurrReport.Language := Language_LC.GetLanguageIdOrDefault(Language_G);
        CompanyInfo_GT.Get();
    end;

    var
        CompanyInfo_GT: Record "Company Information";
        Language_G: Code[10];
        Artikelnr_Caption_Control1117300057Lbl: Label 'Item No.';
        Artikelnr_Caption_Control1117300073Lbl: Label 'Item No.';
        Artikelnr_CaptionLbl: Label 'Item No.';
        CompanyInfo_GT__Bank_Account_No__CaptionLbl: Label 'Account No.';
        CompanyInfo_GT__Bank_Name_CaptionLbl: Label 'Bank';
        CompanyInfo_GT__Fax_No__CaptionLbl: Label 'Fax No.';
        CompanyInfo_GT__Giro_No__CaptionLbl: Label 'Giro No.';
        CompanyInfo_GT__Phone_No__CaptionLbl: Label 'Phone No.';
        CompanyInfo_GT__Registration_No__CaptionLbl: Label 'Reg. No.';
        CompanyInfo_GT__VAT_Registration_No__CaptionLbl: Label 'VAT Reg. No.';
        CompanyAddr_G: array[8] of Text[50];
        Text5079200_G: Text[80];
        Text5079201_G: Text[80];
}

