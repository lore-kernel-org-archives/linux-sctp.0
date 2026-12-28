Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495974;
	b=LRVJ6iPG6+sdGkYXYpmHEPm2TomPaASC0eLDGaq/8Va0wfnrhN9esf4wI7elveCqRrV2
	 kGmn4JNeGnXJAUpWNPPk8En4yZ6c4iTlPbMm4dBQx5udrTKYdIHg3Af3Yl8ARz0w3xyNX
	 nORquLTMxURXgLzqt0iIhhTTS/xwgLZG071WGxkpMzxhF/zN8zir6FP5qgt74vHzZpof1
	 3ygMZYO3yKMoW2WfBi3QLTJC/9y5CHhv5YBE8d2d+I/mC2NYLtBgM/tP5YHrrNLYFvrzZ
	 kLmJpgNdeFw5RRivg66U/bzPcf+3CQ2Qg5htyykLxN2Qu1od1Dxz+H43S9bWQE+TsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495974;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=CzvLTOx6AmrqfdYrJalMpa9LUAQ/aeWWGHiv9Mri+WY=;
	b=fIgXPGuy1c3t3ZNfBCcGPCNVGfixs7Ou/9VwBf1yjrw7v16hOYHRQMKkbrY6No4ek/En
	 ktFTdw8c6LnThAVX57Tz6dagoXGqn86SmCp6e51qJeveAEeEW1KIvb/78ICD2Kn51EpYk
	 OT/Q6YneDE52zDsB78AXOYKiiZp7PMcFurGDKYhh1RDEWMavfQlTMO9+BGgj9SbOvEUG7
	 0vfHA9oqUw8R/wUvyxvbPbCosnfzF4jpE+hFO2ydO+GssICzEepaxRb7zhWUHctikrtZI
	 hHO+hcWbEUJLlfUJRGkRulf/iUVejid/hgcV8SfEiTWmCWwP7EfQJUCmZI8I0/4aCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Yz5k+HwT;
	arc=none smtp.remote-ip=136.175.108.24
Received: from mail-108-mta24.mxroute.com (mail-108-mta24.mxroute.com [136.175.108.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA2C606A31F
	for <linux-sctp@vger.kernel.org>; Mon, 28 Dec 2026 22:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Yz5k+HwT
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta24.mxroute.com (ZoneMTA) with ESMTPSA id 1a2beb68c7d000b42b.00a
 for <linux-sctp@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:12:44 +0000
X-Zone-Loop: 6e93c0265fabbc66214aae70c670114b8f43016f0a1d
Received: by filter007.mxroute.com (Postfix) id 4jyrDk2l62zWZpv;
	Mon, 28 Dec 2026 22:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References; bh=CzvLTOx6AmrqfdYrJalMpa9LUAQ/aeWWGHiv9Mri+WY=; b=Yz5k+HwTG2SKQB
	P3FCM+Gg7ldjE9kme0oRNvRU2q2E7NUCZSjD/S1t5pvtFx0bl4pr+uAbmMXntLMqRIm2HfXv3z9mj
	alDorpZMqEMfhKrGHs/q296+AY4zP96vAyx5QTKnutedul1iRzU0OOcLhvT0LpKV5cv24bH/gpB5s
	/hmsj4O/E+U89NPs6wPCsF7E1wNZfYH19FmlHfvdDDYLcWxcZZSKFyRvs4C46qgrJYd9H+wVvPe87
	e2xCrVaSvhVWcuDJrYAVCJE0PMyPcc3MNmlVfxT9dP9jMrKJ7ilZAO6pJjfmr8HEY/4l/onH6/qtD
	TS+p0+a66vkTL5od3g+w==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiIxG-00000004zSM-0YK7;
	Mon, 28 Dec 2026 23:12:34 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Austin Schuh <austin.linux@gmail.com>,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 0/3] sctp: fix lost messages, leaked sockets and blocked sockets
Date: Mon, 28 Dec 2026 23:12:01 +0100
Message-ID: <20261228221204.3204097-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: valentin@devling.xyz

Patch 1 fixes messages that the receiver acknowledges and then loses when
memory is short.

Patches 2 and 3 have a security impact. Any peer that can set up an
association can cause both, by leaving a message unfinished while the
receiver has it in partial delivery:

- Patch 2: if the program then closes the socket, the peer can keep it
  from ever being freed. This needs a program that subscribed to
  SCTP_PARTIAL_DELIVERY_EVENT, which is off by default.
- Patch 3: if the peer then shuts down the association, a one-to-many
  socket by default delivers no more data, for any association, until it
  is closed. On a one-to-one socket, only the data of that peer is
  affected.

Linux defaults to level 0 of SCTP_FRAGMENT_INTERLEAVE, where a peer can
block a one-to-many socket while its association lasts (RFC 6458,
section 8.1.20, advises level 1). The bug is that the block outlasts the
association.

A Linux sender can cause the block of patch 3 by accident, when the
lifetime of a message expires halfway. Austin Schuh's series [1] fixes
that sender, and the same block after a restart. The code of both series
applies together with git am -3.

The series passes my reproducers of these bugs, lksctp-tools and the SCTP
selftests, also with KASAN. For patch 1, the test makes allocations fail.
Reproducers are available on request.

This series was written and tested with the help of an AI coding
assistant; I reviewed it.

[1] https://lore.kernel.org/all/20261226231437.304988-1-austin.linux@gmail.com/

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504

Valentin D'Emmanuele (3):
  sctp: copy a fragment for reassembly before acknowledging it
  sctp: do not queue a partial delivery event on a closed socket
  sctp: end partial delivery when the association shuts down

 net/sctp/sm_sideeffect.c     |  4 ++++
 net/sctp/stream_interleave.c |  3 ++-
 net/sctp/ulpevent.c          | 26 +++++++++++++++++++-------
 net/sctp/ulpqueue.c          |  5 +++--
 4 files changed, 28 insertions(+), 10 deletions(-)


base-commit: 5622dfedaf514fd78a117364acdb40b4cbbfe2d0
-- 
2.53.0

