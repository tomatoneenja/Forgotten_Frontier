--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local PartyLogic = require(ReplicatedStorage.Shared.PartyLogic)
	local SocialCatalog = require(ReplicatedStorage.Shared.definitions.SocialCatalog)
	local expect = t.expect

	t.test("privacy registry and default", function()
		expect.equal(PartyLogic.isPrivacy("InviteOnly"), true)
		expect.equal(PartyLogic.isPrivacy("FriendsOnly"), true)
		expect.equal(PartyLogic.isPrivacy("Open"), true)
		expect.equal(PartyLogic.isPrivacy("Public"), false)
		expect.equal(PartyLogic.DEFAULT_PRIVACY, "InviteOnly")
	end)

	t.test("cap clamp and full party", function()
		expect.equal(PartyLogic.clampCap(4), 4)
		expect.equal(PartyLogic.clampCap(0), 1)
		expect.equal(PartyLogic.clampCap(99), 8)
		expect.equal(PartyLogic.isFull(4, 4), true)
		expect.equal(PartyLogic.isFull(3, 4), false)
	end)

	t.test("invite expiry and replay", function()
		expect.equal(PartyLogic.inviteExpired(10, 10), true)
		expect.equal(PartyLogic.inviteExpired(11, 10), false)
		expect.equal(PartyLogic.canReplayInvite({ consumed = false, expiresAt = 20 }, 10), true)
		expect.equal(PartyLogic.canReplayInvite({ consumed = true, expiresAt = 20 }, 10), false)
		expect.equal(PartyLogic.canReplayInvite({ consumed = false, expiresAt = 5 }, 10), false)
		expect.equal(PartyLogic.canReplayInvite(nil, 10), false)
	end)

	t.test("leader control and transfer order", function()
		expect.equal(PartyLogic.canControl(7, 7), true)
		expect.equal(PartyLogic.canControl(7, 8), false)
		local nextLeader = PartyLogic.nextLeader({
			{ userId = 1, joinedAt = 10 },
			{ userId = 2, joinedAt = 5 },
			{ userId = 3, joinedAt = 8 },
		}, 1)
		expect.equal(nextLeader, 2)
		expect.equal(PartyLogic.nextLeader({ { userId = 9, joinedAt = 1 } }, 9), nil)
	end)

	t.test("privacy join rules", function()
		expect.equal(PartyLogic.privacyAllowsJoin("Open", false, false), true)
		expect.equal(PartyLogic.privacyAllowsJoin("FriendsOnly", true, false), true)
		expect.equal(PartyLogic.privacyAllowsJoin("FriendsOnly", false, true), false)
		expect.equal(PartyLogic.privacyAllowsJoin("InviteOnly", true, false), false)
		expect.equal(PartyLogic.privacyAllowsJoin("InviteOnly", false, true), true)
	end)

	t.test("disconnect window", function()
		expect.equal(PartyLogic.disconnectExpired(1, 100, 90), true)
		expect.equal(PartyLogic.disconnectExpired(20, 100, 90), false)
		expect.equal(PartyLogic.disconnectExpired(nil, 100, 90), false)
	end)

	t.test("social catalog ids", function()
		expect.equal(SocialCatalog.isSignal("ready"), true)
		expect.equal(SocialCatalog.isSignal("hello"), false)
		expect.equal(SocialCatalog.isEmote("wave"), true)
		expect.equal(SocialCatalog.isCommend("Helpful"), true)
		expect.equal(SocialCatalog.isCommend("FreeText"), false)
		expect.equal(#SocialCatalog.SIGNALS <= 12, true)
	end)
end
