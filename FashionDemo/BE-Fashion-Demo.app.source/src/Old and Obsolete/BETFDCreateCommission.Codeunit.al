#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594445 "BET FD Create Commission"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateCommissions();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo commissions
    /// </summary>
    /// <param name="BETFNCommission"></param>
    /// <param name="CommissionCode"></param>
    /// <param name="Description"></param>
    /// <param name="CommissionType"></param>
    local procedure CreateCommission(var BETFNCommission: Record "BET FN Commission"; CommissionCode: Code[20]; Description: Text[50]; CommissionType: Option)
    begin
        BETFNCommission.Init();
        BETFNCommission.Code := CommissionCode;
        BETFNCommission.Description := Description;
        BETFNCommission.Type := CommissionType;
        BETFNCommission.Insert(true);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo commission lines
    /// </summary>
    /// <param name="BETFNCommissionLine"></param>
    /// <param name="CommissionCode"></param>
    /// <param name="MinAmount"></param>
    /// <param name="MaxAmount"></param>
    /// <param name="CommissionPctg"></param>
    local procedure CreateCommissionLine(var BETFNCommissionLine: Record "BET FN Commission Line 2"; CommissionCode: Code[10]; MinAmount: Decimal; MaxAmount: Decimal; CommissionPctg: Decimal)
    begin
        BETFNCommissionLine.Init();
        BETFNCommissionLine."Commission Code" := CommissionCode;
        BETFNCommissionLine."Minimum Amount (Document)" := MinAmount;
        BETFNCommissionLine."Maximum Line Discount %" := MaxAmount;
        BETFNCommissionLine."Commission %" := CommissionPctg;
        BETFNCommissionLine.Insert();
    end;

    /// <summary>
    /// Creates fashion commissions with comission lines
    /// </summary>
    local procedure CreateCommissions()
    var
        BETFNCommission: Record "BET FN Commission";
        BETFNCommissionLine: Record "BET FN Commission Line 2";
    begin
        // 1. Commissions:
        Clear(BETFNCommission);
        CreateCommission(BETFNCommission, 'E1', 'Amount', BETFNCommission.Type::"Net Turnover");
        Clear(BETFNCommission);
        CreateCommission(BETFNCommission, 'F1', 'Formula', BETFNCommission.Type::"Net Turnover");
        Clear(BETFNCommission);
        CreateCommission(BETFNCommission, 'N1', 'Net turnover 1%', BETFNCommission.Type::"Net Turnover");
        Clear(BETFNCommission);
        CreateCommission(BETFNCommission, 'N3', 'Net turnover 3%', BETFNCommission.Type::"Net Turnover");
        Clear(BETFNCommission);
        CreateCommission(BETFNCommission, 'N4', 'Net turnover 4%', BETFNCommission.Type::"Net Turnover");
        Clear(BETFNCommission);
        CreateCommission(BETFNCommission, 'N5', 'Gross', BETFNCommission.Type::"Gross Turnover");


        // 2. Commission Lines
        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'E1', 15, 10, 6);

        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'F1', 0, 0, 5);
        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'F1', 0, 5, 3);
        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'F1', 1000, 3, 7);

        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'N1', 0, 0, 1);

        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'N3', 0, 0, 3);
        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'N3', 1000, 0, 3.5);
        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'N3', 2000, 0, 4);

        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'N4', 0, 0, 4);

        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'N5', 0, 0, 2);
        Clear(BETFNCommissionLine);
        CreateCommissionLine(BETFNCommissionLine, 'N5', 2000, 0, 3);
    end;
}