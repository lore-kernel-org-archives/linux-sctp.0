Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603938;
	b=OYKCKS8DB6eUZ2VSgphry5UAf1gjdd4HO9EkjKtSfpvlVuBRok++foTyFsXY2rWvUZKT
	 sJsHGNVo/jUp3j9vx6XKW/VASBizYafa3Ytp8JzP+CXuBWDy97Lt8+umWl3CV3MjX70qI
	 1wPMwvi9u3D2mVdUWb8vvWw7rAb01tK4GFm+SV1fairenyeYY79Xb5NdlJ1GEmHbZvH52
	 70UrmiVNbqlaU4Dn7cA0kcgFSS0vH+ItI+OyzX7SqXMve5QzRuTNO/rKpL7PIlnOoORMW
	 rR1YuaADGFscBSbwEoO9QUHCS21YGtI61ceH4uTXpd0c6l/JpxApI2ylrjLFVNeKY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603938;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=VZ+8IUXf24c+XWPAVlCvcey9sv2Wfvcbg4UOoJ+S55w=;
	b=0gh+r7+xjt0S0INCUkIEcoTJTojvVhl4jH3xym+OJkQ9ubdB8XjU+QqZkeNjCmi2C++B
	 pffcFVonC2a8NK3fC+VERm0FExbA7x3lM09Rrsas/eS4EVuXmBybtnV3KhJOni3+pacH8
	 9WPpzibgJl8VICGt+wHPRBqJqgtqm/QeL7N1XrMLaQotNNgLvYQ1kSSG2NLy9EfTDkHSF
	 92n5v/rcB7suLrn65P1ZB3/ATRFAhKLQEugtVH99tXK9ar+/PzbvNVXmhe/6XTVKDN/qf
	 jJRjTarWXJ/dfgQER4hPiCXSL8dKsuMtCzQsi/TBJz+Vip5ilzN2cw1WU4FRPmeNXnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=hcLiRceg;
	arc=none smtp.remote-ip=136.175.108.68
Received: from mail-108-mta68.mxroute.com (mail-108-mta68.mxroute.com [136.175.108.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4738606A335
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 04:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4738606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=hcLiRceg
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta68.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c525f616000b42b.00a
 for <linux-sctp@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 04:12:09 +0000
X-Zone-Loop: fc57a1ec7bfb3ad9cc4f1c41968ac14d0a9d1f5846de
Received: by filter007.mxroute.com (Postfix) id 4jzc940w0pzWZYy;
	Wed, 30 Dec 2026 04:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=VZ+8IUXf24c+XWPAVlCvcey9sv2Wfvcbg4UOoJ+S55w=; b=hcLiRc
	eg8TzgJJCMDbqIAPNAKh3ZDZK5+fRfQoBxd5RT+V7mkqgZPpVdDh+ONOyNSroXktyIbbrgUVDIGWD
	/It/3rY9umz9sG4E73P3XzTnMDUOUj2eJRCpo8ujb7/HYzfUrH7kjrmN4lcx9f3RbJ2v8nOTd0mTw
	wDfwq4Lg9wmPk0uAKFs91IGqREpmXdogFlM0/2vLhMevgItvknDHFN+HrwPUjkijHORboOEwx0vV3
	7hJ/ihDACDfMEy9qCOrZrJzVga311xsDoJRN4FtqiFkT5d5vfH7W3d7Tjl8BTKZH1OrQZdlrP2kgu
	FdcxBo9w6zOAycSCVlAI7m+yEfAQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xil2k-000000063Fq-3juz;
	Wed, 30 Dec 2026 05:12:06 +0100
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
	Austin Schuh <austin.linux@gmail.com>
Subject: Re: [PATCH net 3/3] sctp: end partial delivery when the association shuts down
Date: Wed, 30 Dec 2026 05:11:56 +0100
Message-ID: <20261230041157.324267-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228221204.3204097-4-valentin@devling.xyz>
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-4-valentin@devling.xyz>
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

On Mon, 28 Dec 2026 23:12:04 +0100, I wrote:
> Free what is left in the queues, as the deletion does, and end the
> partial delivery.

Hi all,

Austin saw a complete DATA message disappear on another stream.
Sashiko [1] caught the same thing with ordered I-DATA, this time
on the very same stream! I was flushing ulpq->lobby too early.

In v2 I call abort_pd() first, when an association that reached
ESTABLISHED enters CLOSED. That way we walk the I-DATA streams
once on shutdown or failure and skip temporary associations.

For DATA I move messages from sp->pd_lobby to sk->sk_receive_queue
before draining ulpq->reasm to keep them in order. I wake the reader
even if only this association's messages moved.

In my one-to-many I-DATA KUnit test I now get
SCTP_PARTIAL_DELIVERY_ABORTED, the complete message, then
SCTP_SHUTDOWN_COMP on both shutdown paths, with and without KASAN.

[1] https://sashiko.dev/#/patchset/20261228221204.3204097-1-valentin@devling.xyz?part=3

Valentin
