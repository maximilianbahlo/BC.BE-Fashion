#pragma warning disable AL0432
/// <summary>
/// [feature-management]
/// The enum lists the features that require some data update.
/// Text value must match the key value in the "Feature Key" table, Int value is the implementation codeunit id.
/// </summary>
enum 5079266 "BET FN Feature To Update" implements "BET FN Feature Data Update"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    Extensible = true;
    Access = Public;
    DefaultImplementation = "BET FN Feature Data Update" = "BET FN Feature Data Update Def";
}
#pragma warning restore AL0432