namespace BeTerna.Fashion.Commission.Setup;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.RateCalculation;
using Microsoft.Sales.Document;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595062 "Commission"
{
    Caption = 'Commission';
    LookupPageId = CommissionList;
    DrillDownPageId = CommissionList;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;
    Permissions = tabledata CommissionLine = rd;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Type; Enum CommissionType)
        {
            Caption = 'Type';
            InitValue = "Net Turnover";
            ToolTip = 'Specifies the Type.';
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Validity Date Type"; Enum CommissionDateType)
        {
            Caption = 'Validity Date Type';
            InitValue = "Document Date";
            ToolTip = 'Specifies which sales date determines the validity of commission rates.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CommissionLine2: Record CommissionLine;
    begin
        CommissionLine2.SetRange("Commission Code", Code);
        CommissionLine2.DeleteAll(true);
    end;

    /// <summary>
    /// Checks that the validity date type of this commission supports the given sales document type.
    /// Only sales credit memos are restricted; all other document types pass.
    /// </summary>
    /// <param name="SourceDocumentType">The sales document type the commission is applied to.</param>
    internal procedure CheckSalesDocumentDateType(SourceDocumentType: Enum "Sales Document Type")
    var
        CommissionDate: Interface ICommissionDate;
    begin
        if SourceDocumentType <> SourceDocumentType::"Credit Memo" then
            exit;

        CommissionDate := Rec."Validity Date Type";
        CommissionDate.ValidateForSalesCreditMemo(Rec);
    end;
}

