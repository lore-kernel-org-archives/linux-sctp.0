Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092591;
	b=YbPvZ/pnMLHmEfu8bFlcsOAxviTuRR03JrvaoUQXCirjgq8txRkvzWaWaG8q7mtF98nD
	 8tqApNi2zmzjZhYPpRJpc7kBUIo5rCZCNm3fs7gr4oTINhue0q0vP1GhOvtNxeGdw1YcK
	 j9M12t2WXkFH3wGEuLz2NJft/ATn2gfmW6W4/7r5X6O3lZPgsPuQyLomq4CiGNOiEoBiV
	 Ho5j8IcM4vTADzZEuBbCakZ6FISgI3br4CPglcRuKdrfTP9dmGMYaGIcn1sb3SkVrHkab
	 81UvOC4DAi80K3d61hL40ZEpqgF3Tks3X8kSjyLvmRIeEwe8vwVKIzNPSbSQWuTcFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092591;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sghjCDbdkH7HS9Kp/SbiUx3Nhboxuh0gIbEqtkq7go4=;
	b=MzH0R68ZnZUD1S4zNRZuHEK6HNShiyT4sVrffx1QFFt00rEapuD1KmRK5T1uMtRSI/XS
	 yM27BMmMkscZf9fog9TQKMWATwwZ6Bl3oeOJl7LgrfcHm6gtCN2rKMyaUrZojWXCGRwq6
	 1mEippt2QS/K1KSpj0BGJVQLvTnViIALh6bO9UByAuO80rDDMXBzXhELyhZMCJ+WnpbO/
	 sd+T2JMWpzL7X8lBNdHn2NiIEVSC4LEZEVRtI6Keq/fHEuyYXEocLni5JjcJlAWTYWXYJ
	 83Hhmi/8wsSpMyDPSGuHTeFssz58HuvsVJ7Q6dKaFlZh3RB9puAmZNBamLiXAVuc0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ad4exKS7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25303606A33B;
	Thu, 24 Dec 2026 06:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ad4exKS7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7001F000D9;
	Thu, 24 Dec 2026 06:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092591;
	bh=sghjCDbdkH7HS9Kp/SbiUx3Nhboxuh0gIbEqtkq7go4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ad4exKS7MQBxGIBxZiW26aOo008hR8oUVW1Qd5sF8EuMQLcrmEjVA0v3rSOOZip61
	 XKKuBsyw/GodoMMTsXnP1Q2KxMx4l8nrxora7YGszqQWFCe5iAcEuJqB6sX0LOlM6k
	 guMINCBOr0tOv4UcGgm6qIsDeiDDjJYtkj51nRakUqAmiZ/8NWEyQz5m4aQsFj4tVD
	 kMGGsotLlooakHLHUnl11+9TXvdahhF606Pp0Z+SJud4ONX9sv7gJlR7FtpmOX86Ya
	 EWZ171ZTtXoqKFI59gZ04aCeUErvVE203b77cjRA3HNl9AnVEJvLcvrY54AM8YSP0T
	 4v7L5cjZnHSuQ==
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in
 sctp_assoc_update()
From: netdev-bot+sashiko@kernel.org
To: zhenwenliang@google.com
Cc: linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, wbriggs@cellusys.com
Date: Thu, 24 Dec 2026 06:09:49 +0000
Message-ID: <179809258977.179043.971141033190390586@kernel.org>
In-Reply-To: <20261221180749.3849350-1-zhenwenliang@google.com>
References: <20261221180749.3849350-1-zhenwenliang@google.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes only one place where 'peer.auth_capable set but
  asoc->shkey NULL' can happen, inside sctp_assoc_update().
- [High] In sctp_assoc_update(), the patch moves the
  'asoc->peer.auth_capable = new->peer.auth_capable' assignment from the…

--

sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()

This patch moves the copy of peer.auth_capable in sctp_assoc_update() so it
sits next to sctp_auth_asoc_init_active_key(). It also clears auth_capable
when that call fails. The aim is to keep the ABORT that
sctp_sf_do_assoc_update() sends on failure from calling
sctp_auth_shkey_hold(NULL).

> diff --git a/net/sctp/associola.c b/net/sctp/associola.c
> index c5d520c8d799a..76ff4ef24987b 100644
> --- a/net/sctp/associola.c
> +++ b/net/sctp/associola.c
> @@ -1101,12 +1101,12 @@ int sctp_assoc_update(struct sctp_association *asoc,
>  {
>  	struct sctp_transport *trans;
>  	struct list_head *pos, *temp;
> +	int err;
>  
>  	/* Copy in new parameters of peer. */
>  	asoc->c = new->c;
>  	asoc->peer.rwnd = new->peer.rwnd;
>  	asoc->peer.sack_needed = new->peer.sack_needed;
> -	asoc->peer.auth_capable = new->peer.auth_capable;
>  	asoc->peer.i = new->peer.i;
>  
>  	if (!sctp_tsnmap_init(&asoc->peer.tsn_map, SCTP_TSN_MAP_INITIAL,

[Severity: High]
With the assignment moved down, what value does auth_capable have when
sctp_assoc_update() takes one of its earlier -ENOMEM returns?

sctp_tsnmap_init(), sctp_assoc_add_peer(GFP_ATOMIC) in the else branch, and
sctp_assoc_set_id(GFP_ATOMIC) all return before the new assignment. The
association therefore keeps its old auth_capable and old peer_chunks.

That old value can be 1 while asoc->shkey is NULL, if an earlier
SCTP_CMD_PEER_INIT or SCTP_CMD_ASSOC_SHKEY failed during INIT-ACK processing
in COOKIE_WAIT (see the comment on the second hunk).

An INIT collision from the peer could then reach the same crash site the
commit message describes:

sctp_sf_do_5_2_4_dupcook()      /* tietags case 'B' */
  sctp_sf_do_dupcook_b()
    sctp_sf_do_assoc_update()
      sctp_assoc_update()
        sctp_assoc_add_peer(..., GFP_ATOMIC, ...) fails
        return -ENOMEM;         /* stale auth_capable = 1 */
      sctp_make_abort(asoc, NULL, sizeof(struct sctp_errhdr));
        _sctp_make_chunk()      /* chunk->auth = 1 if ABORT in peer_chunks */
        sctp_control_set_owner_w()
          chunk->shkey = asoc->shkey;   /* NULL */
          sctp_auth_shkey_hold(chunk->shkey);

There is also a narrower case that this patch changes. Before the patch,
auth_capable was overwritten with new->peer.auth_capable at the top of the
function. If the colliding INIT carried no AUTH, the ABORT was not marked
for auth.

After the patch, is the stale 1 kept on these early returns, so that the
ABORT now goes through sctp_auth_shkey_hold(NULL) where it did not before?

> @@ -1186,7 +1186,16 @@ int sctp_assoc_update(struct sctp_association *asoc,
>  	asoc->peer.peer_hmacs = new->peer.peer_hmacs;
>  	new->peer.peer_hmacs = NULL;
>  
> -	return sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> +	/* peer.auth_capable makes chunks listed in peer_chunks use
> +	 * asoc->shkey. Set it only together with a valid key, so the
> +	 * ABORT sent by the caller on failure does not need one.
> +	 */
> +	asoc->peer.auth_capable = new->peer.auth_capable;
> +	err = sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> +	if (err)
> +		asoc->peer.auth_capable = 0;
> +
> +	return err;
>  }

[Severity: High]
The comment states an invariant: auth_capable is set only together with a
valid key. Only this call site enforces it, though. Can the same
init_active_key failure still happen on the INIT-ACK path?

In COOKIE_WAIT, sctp_sf_do_5_1C_ack() queues these two commands:

	sctp_add_cmd_sf(commands, SCTP_CMD_PEER_INIT,
			SCTP_PEER_INIT(initchunk));
	...
	sctp_add_cmd_sf(commands, SCTP_CMD_ASSOC_SHKEY, SCTP_NULL());

During PEER_INIT, sctp_process_ext_param() sets the flag when the peer lists
AUTH in SUPPORTED_EXT:

	if (asoc->ep->auth_enable)
		asoc->peer.auth_capable = 1;

Neither the clean_up nor the nomem exit of sctp_process_init() resets it.
Several GFP_ATOMIC allocations can fail on the way to those exits.

If PEER_INIT succeeds, SCTP_CMD_ASSOC_SHKEY in sctp_cmd_interpreter() calls:

	error = sctp_auth_asoc_init_active_key(asoc,
				GFP_ATOMIC);

sctp_auth_asoc_create_secret() can fail at that point, and the function
returns -ENOMEM before asoc->shkey is assigned. On a fresh connect()
association, shkey is still NULL.

In either case sctp_cmd_interpreter() drops the remaining commands, so the
T1 stop and the NEW_STATE to COOKIE_ECHOED never run. The association stays
alive in COOKIE_WAIT with auth_capable = 1, peer-supplied peer_chunks and
shkey == NULL.

>From there, would any control chunk whose type is in peer_chunks hit the
same NULL hold in sctp_control_set_owner_w()?

	if (chunk->auth) {
		if (!chunk->shkey)
			chunk->shkey = asoc->shkey;
		sctp_auth_shkey_hold(chunk->shkey);
	}

Two triggers appear reachable:

A local close() with SO_LINGER {1,0} or with unread data goes through
sctp_make_abort_user(asoc, NULL, 0). sendmsg(SCTP_ABORT) takes the same
route.

A remote trigger runs in softirq. T1-init retransmits the INIT, and the
peer answers with another INIT-ACK carrying an unrecognized "skip and
report" parameter. sctp_verify_init() then builds an ERROR chunk through
sctp_make_op_error_limited().

Would it be more complete to clear auth_capable on failure inside
sctp_auth_asoc_init_active_key() itself, so every caller is covered? Another
option is to skip marking a control chunk for auth when asoc->shkey is NULL.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221180749.3849350-1-zhenwenliang%40google.com
