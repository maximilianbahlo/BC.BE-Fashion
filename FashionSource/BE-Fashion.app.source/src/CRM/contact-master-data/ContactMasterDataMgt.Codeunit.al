namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Contact;
using Microsoft.CRM.Setup;

codeunit 5581070 "Contact Master Data Mgt"
{
    Access = Public;
    procedure TransferSalutationFormula(var NamePart: array[5] of Text[100]; var Contact: Record Contact; var SalutationFormula: Record "Salutation Formula")
    begin
        case SalutationFormula."Name 1" of
            SalutationFormula."Name 1"::"BET FN Academic Title":
                NamePart[1] := Contact."BET FN Academic Title";
            SalutationFormula."Name 1"::"BET FN Noble Title":
                NamePart[1] := Contact."BET FN Noble Title";
            SalutationFormula."Name 1"::"BET FN Gender":
                NamePart[1] := Format(Contact."BET FN Gender");
        end;

        case SalutationFormula."Name 2" of
            SalutationFormula."Name 2"::"BET FN Academic Title":
                NamePart[2] := Contact."BET FN Academic Title";
            SalutationFormula."Name 2"::"BET FN Noble Title":
                NamePart[2] := Contact."BET FN Noble Title";
            SalutationFormula."Name 2"::"BET FN Gender":
                NamePart[2] := Format(Contact."BET FN Gender");
        end;

        case SalutationFormula."Name 3" of
            SalutationFormula."Name 3"::"BET FN Academic Title":
                NamePart[3] := Contact."BET FN Academic Title";
            SalutationFormula."Name 3"::"BET FN Noble Title":
                NamePart[3] := Contact."BET FN Noble Title";
            SalutationFormula."Name 3"::"BET FN Gender":
                NamePart[3] := Format(Contact."BET FN Gender");
        end;

        case SalutationFormula."Name 4" of
            SalutationFormula."Name 4"::"BET FN Academic Title":
                NamePart[4] := Contact."BET FN Academic Title";
            SalutationFormula."Name 4"::"BET FN Noble Title":
                NamePart[4] := Contact."BET FN Noble Title";
            SalutationFormula."Name 4"::"BET FN Gender":
                NamePart[4] := Format(Contact."BET FN Gender");
        end;

        case SalutationFormula."Name 5" of
            SalutationFormula."Name 5"::"BET FN Academic Title":
                NamePart[5] := Contact."BET FN Academic Title";
            SalutationFormula."Name 5"::"BET FN Noble Title":
                NamePart[5] := Contact."BET FN Noble Title";
            SalutationFormula."Name 5"::"BET FN Gender":
                NamePart[5] := Format(Contact."BET FN Gender");
        end;
    end;
}