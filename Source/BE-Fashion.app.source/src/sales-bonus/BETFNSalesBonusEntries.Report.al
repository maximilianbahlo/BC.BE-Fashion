/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
report 5079349 "BET FN Sales Bonus Entries"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesBonusEntries.rdlc';
    Caption = 'Sales Bonus Entries';

    dataset
    {
        dataitem("Sales Bonus Entry"; "BET FN Sales Bonus Entry")
        {
            DataItemTableView = sorting("Salespers./Purch. Code", "Location Code", "Posting Date");
            RequestFilterFields = "Salespers./Purch. Code", "Posting Date", "Location Code", "Bonus Code", Status;
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(USERID; UserId())
            {
            }
            column(Sales_Bonus_Entry__Salespers__Purch__Code_; "Salespers./Purch. Code")
            {
            }
            column(Salespers_GT_Name; Salespers_GT.Name)
            {
            }
            column(Salespers_GT__First_Name_; Salespers_GT."BET FN First Name")
            {
            }
            column(Sales_Bonus_Entry__Salespers__Purch__Code__Control1117300011; "Salespers./Purch. Code")
            {
            }
            column(Sales_Bonus_Entry__Location_Code_; "Location Code")
            {
            }
            column(Sales_Bonus_Entry__Posting_Date_; "Posting Date")
            {
            }
            column(Sales_Bonus_Entry__Item_No__; "Item No.")
            {
            }
            column(Sales_Bonus_Entry_Quantity; Quantity)
            {
                DecimalPlaces = 0 : 3;
            }
            column(Sales_Bonus_Entry__Bonus_Code_; "Bonus Code")
            {
            }
            column(Sales_Bonus_Entry_Amount; Amount)
            {
            }
            column(Sales_Bonus_Entry_Status; Status)
            {
            }
            column(Text5079200_G___FIELDCAPTION__Salespers__Purch__Code__; TotalForLbl + FieldCaption("Salespers./Purch. Code"))
            {
            }
            column(Sales_Bonus_Entry_Amount_Control1117300032; Amount)
            {
            }
            column(Evaluation_of_the_Salespersons_Item_Sales_BonusCaption; Evaluation_of_the_Salespersons_Item_Sales_BonusCaptionLbl)
            {
            }
            column(Sales_Bonus_EntriesCaption; Sales_Bonus_EntriesCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Sales_Bonus_EntryCaption; Sales_Bonus_EntryCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Sales_PersonCaption; Sales_PersonCaptionLbl)
            {
            }
            column(LocationCaption; LocationCaptionLbl)
            {
            }
            column(Posting_DateCaption; Posting_DateCaptionLbl)
            {
            }
            column(Sales_Bonus_Entry__Item_No__Caption; FieldCaption("Item No."))
            {
            }
            column(Sales_Bonus_Entry_QuantityCaption; FieldCaption(Quantity))
            {
            }
            column(Bonus_CodeCaption; Bonus_CodeCaptionLbl)
            {
            }
            column(Sales_Bonus_Entry_AmountCaption; FieldCaption(Amount))
            {
            }
            column(Sales_Bonus_Entry_StatusCaption; FieldCaption(Status))
            {
            }
            column(Sales_PersonCaption_Control1117300009; Sales_PersonCaption_Control1117300009Lbl)
            {
            }
            column(Sales_Bonus_Entry_Line_No; "Line No")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if not Salespers_GT.Get("Salespers./Purch. Code") then
                    Salespers_GT.Init();
                if SetStatus_G and (Status = Status::Finished) then
                    CurrReport.Skip()
                else begin
                    Status := Status::Finished;
                    Modify();
                end;
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo_G := FieldNo("Salespers./Purch. Code");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(SetStatus; SetStatus_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Set status to finished';
                        ToolTip = 'Specifies if the status should be set to finished.';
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
        Salespers_GT: Record "Salesperson/Purchaser";
        LastFieldNo_G: Integer;
        SetStatus_G: Boolean;
        TotalForLbl: Label 'Total for';
        Evaluation_of_the_Salespersons_Item_Sales_BonusCaptionLbl: Label 'Evaluation of the Salespersons Item Sales Bonus';
        Sales_Bonus_EntriesCaptionLbl: Label 'Sales Bonus Entries';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Sales_Bonus_EntryCaptionLbl: Label 'Sales Bonus Entry';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Sales_PersonCaptionLbl: Label 'Sales Person';
        LocationCaptionLbl: Label 'Location';
        Posting_DateCaptionLbl: Label 'Posting Date';
        Bonus_CodeCaptionLbl: Label 'Bonus Code';
        Sales_PersonCaption_Control1117300009Lbl: Label 'Sales Person';
}

