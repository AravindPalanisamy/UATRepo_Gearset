/**
* @File Name : AccountContactListHandler.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : October 16, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | October 16, 2025 |   | Initial Version
**/

public class AccountContactListHandler {
	@AuraEnabled(cacheable=true)
	public static list<Account> getAccountList(){

		List<Account> AccList = [Select id,Name,Phone,Rating from Account LIMIT 20];

		return AccList;
	}

}