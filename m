Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768969;
	b=ca8Z4q8qre9EHgk6B/UoTa789EkKYMv4fHITiun2QVs1kGF5J3OsaDEmv35cEYwwKlAd
	 QfCjB5rtR0yKK3stp33Cd3T1lYo8ttIFbZeueFYs3Tzq0Vp0ifU/nsZhvb4dRjmBZ3P4q
	 e07V/PWqwTUxRJm9dWRsrcgRyXOKyppDI+L8b4VdW73b4WlKrRKr+ZBZYPRUzuQQMVRm+
	 N+9ub74WQhIelCJPAIFx258xKt41c1jJO3hBwrDcY5erHTpDLZ1YZgcyg2j7NvfCpdZtR
	 3TfJRPFy9GvPyITxuKHNi+U1072S75s8nqeAAKOpILmsZjGFl3H69JWQ2sX88IYjwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768969;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=doU7/caeE0xTzhPBsEF8NaAlzLRUhtb1WHhlfaMndsE=;
	b=doI57CYz84Lm8UOUvfQY1LVg0mkdl0IY0bqa/+tA6FKY1r+Kaga7XJkk0/CZoL+PHa7F
	 6wj4oR6evSkgzdva+9/Ho/zLwsb24UPSkVC4UJ0AniMy1H39J479rAT7yjBPU5VXlTGEh
	 nDPd17se5oolO4WVCXCjYWdkc4EP9eqHijdo+Vx68uQUC7Dbgr2tpcEH/11jK1Pnjax38
	 5+0W4a3Z5u+JpPY3kxNgyL9TYBrwN8nUaIWAdkB9tmiDTHKuF2jE0U5h9TaPf0z4gd0td
	 SfAQJaax0bbQ+MEcals1mr8aylmay8zHsUh+354Qg2Y8q8A9dCrwzernCWDeCfsI4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=OB21tdz7;
	arc=none smtp.remote-ip=136.175.108.46
Received: from mail-108-mta46.mxroute.com (mail-108-mta46.mxroute.com [136.175.108.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90DD606A31F
	for <linux-sctp@vger.kernel.org>; Fri,  1 Jan 2027 02:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=OB21tdz7
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta46.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cefc2691000b42b.00b
 for <linux-sctp@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:02:41 +0000
X-Zone-Loop: c38078a00b5603890b6c9479d111b86c8fcae90e3b0a
Received: by filter007.mxroute.com (Postfix) id 4k0nBm2KXnzWZc8;
	Fri, 01 Jan 2027 02:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=doU7/caeE0xTzhPBsEF8NaAlzLRUhtb1WHhlfaMndsE=; b=OB21td
	z7coML+BcMuIbL9dvvK7B7QLlICd6HBlMWEYum822DyF+UeK2tQz91BV8XbSBO8EzYzpBpSxqOxUa
	X8RTk+fKS0nRIXWUVrxuCNupQI5WWh6z3sJmsz7WC3M3nLeUB354OAftm4urY3yQ835vgDAQcqhQm
	kViTCbbFbnDImNtekRjH4I+j5CueFtYyk5G1TBh8Hygs/q/Rt+GyFv0/XG1jRNX7msnsmwdW56bH/
	5fR3zAWa5mtNO4zEft7Fk4nAO5jeAbw7R3Gosgr8Gxhw0EekiL2LJhHTbxNbtPDLECSs899RFwz5i
	TKYGpje+R3ROZ+mBmFMpTltjKKdw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjRyZ-0000000H8Wr-0BDV;
	Fri, 01 Jan 2027 03:02:39 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Austin Schuh <austin.linux@gmail.com>
Subject: Re: [PATCH net 3/3] sctp: end partial delivery when the association shuts down
Date: Fri,  1 Jan 2027 03:01:58 +0100
Message-ID: <20270101020159.2600506-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871235550.2435140.4329313790315413174@kernel.org>
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-4-valentin@devling.xyz> <179871235550.2435140.4329313790315413174@kernel.org>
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

On Thu, 31 Dec 2026 10:19:15 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does flushing before abort_pd() in sctp_cmd_delete_tcb() also discard
> complete messages that were already acknowledged?

Hi all,

Yes. Austin saw this with DATA on another stream [1]. In v2
sctp_cmd_new_state() calls abort_pd() on entry to CLOSED from
ESTABLISHED or later, before flushing or queuing SCTP_SHUTDOWN_COMP
or SCTP_COMM_LOST.

That skips temporary associations and the second call on failure.
Graceful I-DATA shutdown walks the streams once. In my one-to-many
KUnit test [2] both shutdown paths gave the abort, the complete
ordered I-DATA message on the same stream, then SCTP_SHUTDOWN_COMP.

Only DATA had the socket-wide stall. I release sp->pd_lobby before
draining ulpq->reasm to preserve stream order. No partial delivery
starts in CLOSED.

> Can this abort_pd() call make events readable without waking the reader?

Yes. With another association in partial delivery, sctp_clear_pd()
can move messages and return 0. In CLOSED I check under the socket
lock whether sp->pd_lobby shrank. That's enough to wake the reader
even without an abort event, and leaves other callers alone.

I've named patch 2 as a backport prerequisite. Otherwise the event
can hold the socket and port after close.

Restart keeps the association alive, so I'd keep it separate.
It's still open on net. Austin proposes a fix in v3 6/10 [3].

I'll leave changes to the event fields and documentation separate.
DATA still reports zero for pdapi_stream and pdapi_seq. I-DATA
reports the stream and MID and sets bit 0 of pdapi_flags for
unordered messages. The comment calling it unused is stale.

[1] https://lore.kernel.org/netdev/CABsbf=G6JEpM_BWFj6p_xg74QJEb2M+45NZ3OYPJo=MdSo2xTw@mail.gmail.com/
[2] https://lore.kernel.org/netdev/20261230041157.324267-1-valentin@devling.xyz/
[3] https://lore.kernel.org/netdev/20261226231437.304988-7-austin.linux@gmail.com/

Valentin
