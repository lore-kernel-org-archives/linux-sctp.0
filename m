Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355774;
	b=gKAwES8GuOG/tCKwXhurMUHHXv1oXxbhoGzpmFvWMhVoPBbzGkRnrHgwBuJCzs7O7lLp
	 YPrLWRueB98jl7Sw5OrBP/WA+Oy7JgyXatT4nqBEhb8Pl9V/4kC6KNL4l/61oiEyT4MC5
	 u9LoztTOCI+wl6ui0GINnElIVBB+BrxHQJ9OagwB2FpAnPJ981qKe5gNzQLCrPopkk4S2
	 JLceAf+Gutj+Y/iYJrjrib+h9mgG2fX8JCXllb1I5cZVtggiJnJRCoenAPZMznF95yBNw
	 M2zcitIGc/+umipx38M0HXM42HVZ+IOvK4WjU1evR26ffViXoJZM9vvxLAYAwT/dq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355774;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TzPiE986C7/vOMlS74QNByYM3mfx23Ou83QzZy1elos=;
	b=T/PdPh2SyLNC3Lo1qnlAX+tRJ+B2fcCY78+7YksTZf4+8pZlNSsDX8n1o+Km8RAtfbtk
	 7xE//EwfjXX4K0yXRjnVmTWnDyKD43bNpEPpBK2JfdLyyMD91CcvF3fgu0gK2o6yHXChR
	 XxADSnJHZb21VvGZp3vnXMRAYeE+e5SspekaGhGEWvpqnBdU6wtAcvX0kLwpZwDt8eiTn
	 d3w0TCL8Sdnhi1TGOf9Jealp1yEKefuyKCTRBaALBCaSn1LBoEBodR2quGFGzjs1tqTv+
	 3gMZJPp1EYjgYTY5IX3eJ/3M4T09zZMGTCnYKRhVQ13qF1IKil92N2R4J6Jkf50iBAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9HerZWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A92A606A31D;
	Tue, 15 Dec 2026 17:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9HerZWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE001F00936;
	Tue, 15 Dec 2026 17:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355773;
	bh=TzPiE986C7/vOMlS74QNByYM3mfx23Ou83QzZy1elos=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=j9HerZWSas9Ueekjl8B+1VpY/RqOU8ixGFEKos7OrPbAwjhNRMGyv4jmsSzbCsyS1
	 F3GTL7/gcJoDfE4TqMaSrYHzm3l4I0R0zSrxbwW2C8mHUJMsx9jsiErYrN0IFealbk
	 q+r4Jh3Z3o55KtU0D8RTN0BMxrcCd6lsx4OV9SyIJrU1a3JorxkuaIAP/WeXgs+qqF
	 77Ohuo246bdsvYJM3yXNNX+QjZrNLAU8wy0O899EK9bBEWtNQmIHrutV2uNmCUwNxH
	 E+ERBL+U1TULLVKOSJZGGb+SjOjv9vV3u1YOC8pDh+5RneoXGfSgN11kDhfNmM0oZ3
	 TtG3UPrPn4AYg==
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl
 handlers
From: netdev-bot+sashiko@kernel.org
To: irogers@google.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, daniel@iogearbox.net, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 elkin@google.com
Date: Tue, 15 Dec 2026 17:29:32 +0000
Message-ID: <179735577218.3136.8749780307737485830@kernel.org>
In-Reply-To: <20261211171106.2775243-1-irogers@google.com>
References: <20261211171106.2775243-1-irogers@google.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/sctp/sysctl.c, proc_sctp_do_auth() still parses
  net.sctp.auth_enable with plain proc_dointvec() and no bounds, so it…

--

sctp: Fix uninitialized new_value in custom sysctl handlers

This patch fixes five SCTP sysctl handlers that pointed tbl.data at an
uninitialized stack variable before calling proc_dointvec() on writes.
rto_min and rto_max now use proc_dointvec_minmax(). The auth_enable,
udp_port and probe_interval handlers now set new_value from the current
setting and return early on reads, and the auth_enable and udp_port
writes are serialized with sctp_sysctl_mutex.

> diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> index 2b94c211427de..1d89cb786be90 100644
> --- a/net/sctp/sysctl.c
> +++ b/net/sctp/sysctl.c

[ ... ]

> @@ -492,30 +434,30 @@ static int proc_sctp_do_auth(const struct ctl_table *ctl, int write,
>  	struct ctl_table tbl;
>  	int new_value, ret;
>  
> +	if (!write)
> +		return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
>  	memset(&tbl, 0, sizeof(struct ctl_table));
>  	tbl.maxlen = sizeof(unsigned int);
> +	tbl.data = &new_value;
>  
> -	if (write)
> -		tbl.data = &new_value;
> -	else
> -		tbl.data = &net->sctp.auth_enable;
> -
> +	mutex_lock(&sctp_sysctl_mutex);
> +	new_value = net->sctp.auth_enable;
>  	ret = proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -	if (write && ret == 0) {
> +	if (ret == 0 && new_value != net->sctp.auth_enable) {
>  		struct sock *sk = net->sctp.ctl_sock;
>  
> -		net->sctp.auth_enable = new_value;
> +		WRITE_ONCE(net->sctp.auth_enable, new_value);
>  		/* Update the value in the control socket */
>  		lock_sock(sk);
>  		sctp_sk(sk)->ep->auth_enable = new_value;
>  		release_sock(sk);
>  	}

[Severity: Medium]
Since proc_sctp_do_auth() is being rewritten anyway, should the parsed
value be limited to 0 or 1 here?

proc_dointvec() accepts any int. The auth_enable entry in sctp_net_table
has no extra1/extra2, so values such as 2, -1 or INT_MAX are stored
unchanged in net->sctp.auth_enable. Documentation/networking/ip-sysctl.rst
describes auth_enable as a BOOLEAN that only takes 0 or 1.

The endpoint field is a 1-bit bitfield:

include/net/sctp/structs.h:struct sctp_endpoint {
    ...
	__u8  ecn_enable:1,
	      auth_enable:1,
    ...
}

So after "echo 2 > /proc/sys/net/sctp/auth_enable", the sysctl reads back
as 2, but the control socket gets ep->auth_enable = 0.

sctp_endpoint_init() copies the value into every new endpoint the same
way, so sctp_auth_init() is skipped:

net/sctp/endpointola.c:sctp_endpoint_init() {
    ...
	ep->auth_enable = net->sctp.auth_enable;
	if (ep->auth_enable) {
		if (sctp_auth_init(ep, gfp))
    ...
}

sctp_auth_chunk_verify() still checks the untruncated value:

	if (!net->sctp.auth_enable || !asoc->peer.auth_capable)

As a result, the netns-level and endpoint-level views of AUTH disagree.
For comparison, sctp_setsockopt_auth_supported() normalises its input
with !!params->assoc_value.

The unbounded parse predates this patch. However, the commit message
says the sysctls:

    reject out-of-range and negative inputs

Is that accurate for auth_enable? A write of -1 appears to succeed and
read back as -1.

Would parsing with proc_dointvec_minmax() and SYSCTL_ZERO/SYSCTL_ONE
bounds on the temporary tbl, or storing !!new_value, fix this?

>  	mutex_unlock(&sctp_sysctl_mutex);
>  
>  	return ret;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211171106.2775243-1-irogers%40google.com
