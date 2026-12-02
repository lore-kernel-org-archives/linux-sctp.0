Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206446;
	b=aK2/Zw8lkooVs5iEPrAmZU/d7GnRpYwiFURVAaEkY+6c5z3oUDOCJFFmuBRXUFN87K0D
	 FUeYTwkuuZA4EdJsUj08CLUvMvxe09ovH/ydZtU366Eo2qUw/MfCuQ3BUwJ41Biubsxc3
	 8jb3Dmj9S3QkZzAIALkA1OZuCSW4N/IlYh6BWiUFAsV8jGmw4QrwqWfa8rqYufOjNR6Ja
	 UavOJQk3yJhKsvwcxvG7m4LQ2IhvoPeOheBlR2jukAGsh8489KCFVf3sS8Ah5aB6Hy04T
	 hPCYsN+l7itGnuk9zS5iiMPLeT9JnQphoHNbDP0Jw7VIOjL1/KXbEMXSJcUJO7UCtbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rsjPFedBCmOZuNFkfpYQP3oIe3ydPlztzh6YUMJrAfk=;
	b=4tc9L815G4A8/ah0YvYU88/xGVdwgUMyUgIrQHcZH3TKmfX8/9Pd62dydg663B7Vzvt/
	 zMtmUo6sGKnfg6bSc6KIhEpymrUIjUFGkSgVUCcQDO7migpDjSzOrN9X3K6o9A1/Wy6xu
	 Z2bZml/16AVrQ/f8M9dRLryD+mKd94vzKdtHotHWjxvwzg5rrWKXIHLvEYgPjs7p1UMl7
	 +XKPrOKpaLJO9nfv9KrMvdk3q/rbMpOrdS79brQ4n8WYGbMhXQlFZDPcHb+Ad0lfnuyK9
	 GJ+othMZhvNgmb/5stwsEIPVwFLiEsEugSZGcRp6XvrWW9v3i9Mz1KcIIrNfhMB9Fjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BDlN/21f";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243E5606A32A
	for <linux-sctp@vger.kernel.org>; Wed,  2 Dec 2026 10:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243E5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDlN/21f
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so2678364a91.1
        for <linux-sctp@vger.kernel.org>; Wed, 02 Dec 2026 02:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206445; x=1796811245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsjPFedBCmOZuNFkfpYQP3oIe3ydPlztzh6YUMJrAfk=;
        b=BDlN/21fvurzTOAC3e4egBJZL3VKaOZLw6SwMiNaRtiWwILu1UDnFlmcQ+fypzn+K0
         uJdu5QmYNbcXEBDBGU2xX0kZFMbuhouaQe9NhS+R1JJV+3QMbhSbrH2BL7Ck2VATQDZu
         UHOCxEh5U4JBj6eHX0mG8k13LUD17ipjD5U3qPGnOOTg42RzjIqhYWNK64oSgd66NCar
         N++nAgWYN1c08ZqM45gPw4CR5Z4cOUZ5y8tPHmvc3MqpwJdSrtxTegQVf65Q9FCFgpNN
         eQwGD/G0qmSLiaI0Vy2YC7Q6z1kAyMdYCdL0lBbqVH/9lyPFq5LSBUHmzBfgtF0UrYGi
         qdEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206445; x=1796811245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsjPFedBCmOZuNFkfpYQP3oIe3ydPlztzh6YUMJrAfk=;
        b=chZ/o4P9FFpcErMt5jENxMUL4rv+HRZxzMTgvSGGD/qoRDMJ7LhDuhxl8NSwRGuXet
         UAcuDopfOfgH9DrCYvVy4PlNjRb+Fx3hGOV/Z//w7TdC3hCpJccAcKOE4p7PHvgeCiCs
         IzGdu7qPICFSruUkO3lBsd7x7+7aXKbGuTyAaXZJFIC3PbmzCJgCAIM05cCYynPU/IE4
         /A3hX4dzcGtD243Are1M3M7+PaieMlVtjcyAL5IONdckgipFhpbMQhfDC7BBgJ42Z2sp
         53S3SO+5rLbcG5gjXbGNyD9jCzHA1DnMJaRDzaBTBgbEYRkuD+iFBS1XsM8TCn7nX4As
         TO9w==
X-Gm-Message-State: APuU4Z9jJ9TqNAWIkdHKMIAGblgYJTnZgSzpa753GvYpXS7lNurqzOWT
	dCezm84T5JK2An/TsplnFu07e3CQ+jlEltXuzfvnXXgQDgLAyZLMx4jw
X-Gm-Gg: AZFdTZcnHAAtEtckIjcok1SGIED+oVQ31euJpmtVuhOGhJMK0lY7iWj+WCDcVTE+y2P
	hANNY6LF9QE50CHIqiK3glQkc+H+dFPYwsZvBO6SYKjv7kGaEhPxoLkZAvEoJHjM1O8KRlsBK6O
	Jdo7mtFPM//Vf+N++GUxZLM3rgHbHXECs97n6edp7QGdLUiETfe5sejd3aApD32oHPxLYM5X2kb
	v6CE28DdaOJC1kvqPk312ucRJj7s9F/NEBuB+u76JM9dFj4uoX8FUiujFlX5BY3RJsXdJsYv1i4
	ggISjk+SaxN0nS+0nJ2Rjwu8bhGUFcnTXArA2YedRubuDiVkGZOjLFtC2L1dh4FnUxG5XeujXFx
	tIXekkguxImelEwP/2fkDovQfVYTE99ySDIMbfo3ImARsSw6aARgmX/Xyh3ZegDQBqXxhscgabC
	wdOVF5w1heQvJSyMNyfq9LSWhwuJnC+gdAPYYxXa1FWpB9d8kvcswuj9r1vSVdHryo15INWY5yx
	TZAP8IxQGQak6pRCRPXiWJmaJPDaT3QKj5e8co/w+rvnBQ4mRkmBj8ge9BnJ2yMATKjAT2LKy89
	35UDV5o2hITMK+1zG73TsFTWRDgcStp9HzifaM0wlj32Irs4+BlBLu3uJVaHxM7LN+baB7yuOno
	=
X-Received: by 2002:a17:90b:388c:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b41c9b2becmr42254279a91.15.1796206445219;
        Wed, 02 Dec 2026 02:14:05 -0800 (PST)
Received: from BSDHENRYMA-PC1.localdomain ([43.132.141.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b21e19fsm24469258a91.0.2026.12.02.02.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:14:03 -0800 (PST)
From: Henry Martin <bsdhenrymartin@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Simon Horman <horms@kernel.org>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	Henry Martin <bsdhenrymartin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] sctp: don't count pending-deleted addresses as survivors on bindx del
Date: Wed,  2 Dec 2026 18:13:55 +0800
Message-ID: <20261202101355.540636-1-bsdhenrymartin@gmail.com>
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

sctp_send_asconf_del_ip() uses sctp_find_unmatch_addr() to make sure a
bindx delete keeps at least one address in the association.  The lookup
counts entries that are already marked SCTP_ADDR_DEL by a previous
delete request as survivors.  With a peer that holds back the ASCONF
acks, two sequential bindx deletes each pass the check while together
marking every address for deletion.  Once the peer acks both deletes,
the association's address list is empty.

An empty address list breaks its consumers.  SCTP diag reads the list
head as an address and returns 16 bytes of association memory in
idiag_src.  A following bindx add builds an ASCONF from a bogus address
taken from the empty list head, whose address family matches no sctp_af,
and dereferences a NULL af pointer.

e.g. on mainline v7.4-rc4 (KASAN build):

 Oops: general protection fault (non-canonical 0xdffffc000000000b)
 KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
 CPU: 1 UID: 1000 PID: 81 Comm: poc-crash Not tainted 7.4.0-rc4 #1
 RIP: 0010:sctp_make_asconf+0xd9/0x280
 Call Trace:
  sctp_make_asconf_update_ip+0x243/0x540
  sctp_send_asconf_add_ip+0x366/0xc90
  sctp_setsockopt+0x1986/0x9410
  do_sock_setsockopt+0xb2/0x160
  __sys_setsockopt+0xdd/0x140

An address that is already being deleted cannot serve as the remaining
address, so skip SCTP_ADDR_DEL entries in the survivor lookup.  The
existing keep-last handling then holds the final address back, same as
it already does for a single-address delete.

Two more places have to agree with that rule:

  - sctp_asconf_param_success() resets the address state to
    SCTP_ADDR_SRC on an ADD_IP ack, even when a delete for that address
    is still queued.  That drops the SCTP_ADDR_DEL mark and lets the
    next delete count the address as a survivor again.  Keep the mark
    for an address that is being deleted.

  - the keep-last path sets src_out_of_asoc_ok so that a later bindx add
    can use the new address as a source while no SCTP_ADDR_SRC address
    is left.  sctp_process_asconf_ack() clears that flag on any
    error-free ack, even if asconf_addr_del_pending is still set, which
    leaves the association with no usable source address.  Clear the
    flag only once the pending delete is gone.

While there, update the comments that describe the survivor lookup.

This issue was discovered by Tencent CodeBuddy Security.

Cc: stable@vger.kernel.org
Fixes: f57d96b2e92d ("[SCTP]: Change use_as_src into a full address state")
Link: https://lore.kernel.org/netdev/20261127065017.2922776-1-bsdhenrymartin@gmail.com/
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
---
Changes in v2:
- Skip SCTP_ADDR_DEL entries when an ADD_IP ack sets an address to
  SCTP_ADDR_SRC, so a queued delete is no longer cancelled by the ack.
- Keep src_out_of_asoc_ok set while asconf_addr_del_pending is non-NULL,
  so a newly added address can still be used as the source.
- Update the comments describing the survivor lookup.
---
 net/sctp/bind_addr.c     | 8 +++++++-
 net/sctp/sm_make_chunk.c | 6 ++++--
 net/sctp/socket.c        | 6 +++---
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
index 31737f144c7f0..7a5890877ff0e 100644
--- a/net/sctp/bind_addr.c
+++ b/net/sctp/bind_addr.c
@@ -427,7 +427,7 @@ int sctp_bind_addr_state(const struct sctp_bind_addr *bp,
 }
 
 /* Find the first address in the bind address list that is not present in
- * the addrs packed array.
+ * the addrs packed array and is not being deleted.
  */
 union sctp_addr *sctp_find_unmatch_addr(struct sctp_bind_addr	*bp,
 					const union sctp_addr	*addrs,
@@ -445,6 +445,12 @@ union sctp_addr *sctp_find_unmatch_addr(struct sctp_bind_addr	*bp,
 	 * can't change.
 	 */
 	list_for_each_entry(laddr, &bp->address_list, list) {
+		/* An address already being deleted cannot serve as the
+		 * one remaining address.
+		 */
+		if (laddr->state == SCTP_ADDR_DEL)
+			continue;
+
 		addr_buf = (union sctp_addr *)addrs;
 		for (i = 0; i < addrcnt; i++) {
 			addr = addr_buf;
diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
index ba0474c2a0bc8..877c139c9ed62 100644
--- a/net/sctp/sm_make_chunk.c
+++ b/net/sctp/sm_make_chunk.c
@@ -3393,7 +3393,8 @@ static void sctp_asconf_param_success(struct sctp_association *asoc,
 		 */
 		local_bh_disable();
 		list_for_each_entry(saddr, &bp->address_list, list) {
-			if (sctp_cmp_addr_exact(&saddr->a, &addr))
+			if (sctp_cmp_addr_exact(&saddr->a, &addr) &&
+			    saddr->state != SCTP_ADDR_DEL)
 				saddr->state = SCTP_ADDR_SRC;
 		}
 		local_bh_enable();
@@ -3558,7 +3559,8 @@ int sctp_process_asconf_ack(struct sctp_association *asoc,
 		asconf_len -= length;
 	}
 
-	if (no_err && asoc->src_out_of_asoc_ok) {
+	if (no_err && asoc->src_out_of_asoc_ok &&
+	    !asoc->asconf_addr_del_pending) {
 		asoc->src_out_of_asoc_ok = 0;
 		sctp_transport_immediate_rtx(asoc->peer.primary_path);
 	}
diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index bc68af88e2710..173804240e166 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -855,9 +855,9 @@ static int sctp_send_asconf_del_ip(struct sock		*sk,
 			continue;
 
 		/* Find one address in the association's bind address list
-		 * that is not in the packed array of addresses. This is to
-		 * make sure that we do not delete all the addresses in the
-		 * association.
+		 * that is not in the packed array of addresses and is not
+		 * being deleted. This is to make sure that we do not delete
+		 * all the addresses in the association.
 		 */
 		bp = &asoc->base.bind_addr;
 		laddr = sctp_find_unmatch_addr(bp, (union sctp_addr *)addrs,
-- 
2.53.0

