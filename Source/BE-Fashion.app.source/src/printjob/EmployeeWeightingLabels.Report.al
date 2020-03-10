report 5079341 "Employee Weighting Labels"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/EmployeeWeightingLabels.rdlc';
    Caption = 'Employee Weighting Labels';

    dataset
    {
        dataitem("Printjob Item"; "Printjob Item")
        {
            RequestFilterFields = "Document No.", "Employee No.";
            column(USERID; UserId())
            {
            }
            column(TIME; Time())
            {
            }
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(CompanyInformation_GT_Name; CompanyInformation_GT.Name)
            {
            }
            column(Printjob_Item__Document_No__; "Document No.")
            {
            }
            column(Printjob_Item_Date; Date)
            {
            }
            column(Printjob_Item__Weighting_Base_; "Weighting Base")
            {
            }
            column(Printjob_Item__Employee_No__; "Employee No.")
            {
            }
            column(Printjob_Item__No__of_Labels_; "No. of Labels")
            {
            }
            column(EmployeeName_G; EmployeeName_G)
            {
            }
            column(Printjob_Item__No__of_Labels__Control33; "No. of Labels")
            {
            }
            column(Printjob_Item__Weighting_Base__Control36; "Weighting Base")
            {
            }
            column(Employee_Weighting_ListCaption; Employee_Weighting_ListCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Document_No_Caption; Document_No_CaptionLbl)
            {
            }
            column(DateCaption; DateCaptionLbl)
            {
            }
            column(Weighting_BaseCaption; Weighting_BaseCaptionLbl)
            {
            }
            column(No__of_LabelsCaption; No__of_LabelsCaptionLbl)
            {
            }
            column(Employee_No_Caption; Employee_No_CaptionLbl)
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(Employee_Weighting_ListCaption_Control1117300008; Employee_Weighting_ListCaption_Control1117300008Lbl)
            {
            }
            column(Total_Caption; Total_CaptionLbl)
            {
            }
            column(Printjob_Item_Item_No_; "Item No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Clear(EmployeeName_G);
                SalespersonPurchaser_GT.Reset();
                if SalespersonPurchaser_GT.Get("Employee No.") then
                    EmployeeName_G := SalespersonPurchaser_GT.Name;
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

    trigger OnPreReport()
    begin
        CompanyInformation_GT.Reset();
        CompanyInformation_GT.Get();
    end;

    var
        CompanyInformation_GT: Record "Company Information";
        SalespersonPurchaser_GT: Record "Salesperson/Purchaser";
        EmployeeName_G: Text[50];
        Employee_Weighting_ListCaptionLbl: Label 'Employee Weighting List';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Document_No_CaptionLbl: Label 'Document No.';
        DateCaptionLbl: Label 'Date';
        Weighting_BaseCaptionLbl: Label 'Weighting Base';
        No__of_LabelsCaptionLbl: Label 'No. of Labels';
        Employee_No_CaptionLbl: Label 'Employee No.';
        NameCaptionLbl: Label 'Name';
        PageCaptionLbl: Label 'Page';
        Employee_Weighting_ListCaption_Control1117300008Lbl: Label 'Employee Weighting List';
        Total_CaptionLbl: Label 'Total:';
}

