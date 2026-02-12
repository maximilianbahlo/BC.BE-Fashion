codeunit 5079338 "BET FN Skip Whse Rcpt Line Cr"
{
    Access = Public;
    SingleInstance = true;

    var
        SkipLineCreation: Boolean;

    procedure SetSkipLineCreation(SkipLineCreationParam: Boolean)
    begin
        SkipLineCreation := SkipLineCreationParam;
    end;

    procedure GetSkipLineCreation(): Boolean
    begin
        exit(SkipLineCreation);
    end;

}
