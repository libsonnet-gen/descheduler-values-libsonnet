{
  cmdOptions: {
    // Default: `3`
    withV(v): { cmdOptions+: { v: v } },
  },
  deschedulerPolicy: {
    // Transforms each element using the function f.
    mapProfiles(f): { deschedulerPolicy+: { profiles: std.map(f, super.profiles) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapProfilesByName(name, transformFunc): { deschedulerPolicy+: { profiles: [if c.name == name then transformFunc(c) else c for c in super.profiles] } },
    // Helpers to construct a single item of `profiles`.
    profiles: {
      // Transforms each element using the function f.
      mapPluginConfig(f): { pluginConfig: std.map(f, super.pluginConfig) },
      // Transforms the element whose `name` matches using transformFunc.
      mapPluginConfigByName(name, transformFunc): { pluginConfig: [if c.name == name then transformFunc(c) else c for c in super.pluginConfig] },
      // Helpers to construct a single item of `pluginConfig`.
      pluginConfig: {
        args: {
          // Transforms each element using the function f.
          mapNodeAffinityType(f): { args+: { nodeAffinityType: std.map(f, super.nodeAffinityType) } },
          podProtections: {
            // Transforms each element using the function f.
            mapDefaultDisabled(f): { args+: { podProtections+: { defaultDisabled: std.map(f, super.defaultDisabled) } } },
            // Transforms each element using the function f.
            mapExtraEnabled(f): { args+: { podProtections+: { extraEnabled: std.map(f, super.extraEnabled) } } },
            withDefaultDisabled(defaultDisabled): { args+: { podProtections+: { defaultDisabled: if std.isArray(v=defaultDisabled) then defaultDisabled else [defaultDisabled] } } },
            // **Note:** This function appends passed data to existing values
            withDefaultDisabledMixin(defaultDisabled): { args+: { podProtections+: { defaultDisabled+: if std.isArray(v=defaultDisabled) then defaultDisabled else [defaultDisabled] } } },
            withExtraEnabled(extraEnabled): { args+: { podProtections+: { extraEnabled: if std.isArray(v=extraEnabled) then extraEnabled else [extraEnabled] } } },
            // **Note:** This function appends passed data to existing values
            withExtraEnabledMixin(extraEnabled): { args+: { podProtections+: { extraEnabled+: if std.isArray(v=extraEnabled) then extraEnabled else [extraEnabled] } } },
          },
          targetThresholds: {
            // Default: `50`
            withCpu(cpu): { args+: { targetThresholds+: { cpu: cpu } } },
            // Default: `50`
            withMemory(memory): { args+: { targetThresholds+: { memory: memory } } },
            // Default: `50`
            withPods(pods): { args+: { targetThresholds+: { pods: pods } } },
          },
          thresholds: {
            // Default: `20`
            withCpu(cpu): { args+: { thresholds+: { cpu: cpu } } },
            // Default: `20`
            withMemory(memory): { args+: { thresholds+: { memory: memory } } },
            // Default: `20`
            withPods(pods): { args+: { thresholds+: { pods: pods } } },
          },
          // Default: `true`
          withIncludingInitContainers(includingInitContainers): { args+: { includingInitContainers: includingInitContainers } },
          withNodeAffinityType(nodeAffinityType): { args+: { nodeAffinityType: if std.isArray(v=nodeAffinityType) then nodeAffinityType else [nodeAffinityType] } },
          // **Note:** This function appends passed data to existing values
          withNodeAffinityTypeMixin(nodeAffinityType): { args+: { nodeAffinityType+: if std.isArray(v=nodeAffinityType) then nodeAffinityType else [nodeAffinityType] } },
          withPodProtections(podProtections): { args+: { podProtections: podProtections } },
          // **Note:** This function merges passed data with existing values
          withPodProtectionsMixin(podProtections): { args+: { podProtections+: podProtections } },
          // Default: `100`
          withPodRestartThreshold(podRestartThreshold): { args+: { podRestartThreshold: podRestartThreshold } },
          withTargetThresholds(targetThresholds): { args+: { targetThresholds: targetThresholds } },
          // **Note:** This function merges passed data with existing values
          withTargetThresholdsMixin(targetThresholds): { args+: { targetThresholds+: targetThresholds } },
          withThresholds(thresholds): { args+: { thresholds: thresholds } },
          // **Note:** This function merges passed data with existing values
          withThresholdsMixin(thresholds): { args+: { thresholds+: thresholds } },
        },
        withArgs(args): { args: args },
        // **Note:** This function merges passed data with existing values
        withArgsMixin(args): { args+: args },
        withName(name): { name: name },
      },
      plugins: {
        balance: {
          // Transforms each element using the function f.
          mapEnabled(f): { plugins+: { balance+: { enabled: std.map(f, super.enabled) } } },
          withEnabled(enabled): { plugins+: { balance+: { enabled: if std.isArray(v=enabled) then enabled else [enabled] } } },
          // **Note:** This function appends passed data to existing values
          withEnabledMixin(enabled): { plugins+: { balance+: { enabled+: if std.isArray(v=enabled) then enabled else [enabled] } } },
        },
        deschedule: {
          // Transforms each element using the function f.
          mapEnabled(f): { plugins+: { deschedule+: { enabled: std.map(f, super.enabled) } } },
          withEnabled(enabled): { plugins+: { deschedule+: { enabled: if std.isArray(v=enabled) then enabled else [enabled] } } },
          // **Note:** This function appends passed data to existing values
          withEnabledMixin(enabled): { plugins+: { deschedule+: { enabled+: if std.isArray(v=enabled) then enabled else [enabled] } } },
        },
        withBalance(balance): { plugins+: { balance: balance } },
        // **Note:** This function merges passed data with existing values
        withBalanceMixin(balance): { plugins+: { balance+: balance } },
        withDeschedule(deschedule): { plugins+: { deschedule: deschedule } },
        // **Note:** This function merges passed data with existing values
        withDescheduleMixin(deschedule): { plugins+: { deschedule+: deschedule } },
      },
      // Default: `"default"`
      withName(name): { name: name },
      withPluginConfig(pluginConfig): { pluginConfig: if std.isArray(v=pluginConfig) then pluginConfig else [pluginConfig] },
      // **Note:** This function appends passed data to existing values
      withPluginConfigMixin(pluginConfig): { pluginConfig+: if std.isArray(v=pluginConfig) then pluginConfig else [pluginConfig] },
      withPlugins(plugins): { plugins: plugins },
      // **Note:** This function merges passed data with existing values
      withPluginsMixin(plugins): { plugins+: plugins },
    },
    withProfiles(profiles): { deschedulerPolicy+: { profiles: if std.isArray(v=profiles) then profiles else [profiles] } },
    // **Note:** This function appends passed data to existing values
    withProfilesMixin(profiles): { deschedulerPolicy+: { profiles+: if std.isArray(v=profiles) then profiles else [profiles] } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"registry.k8s.io/descheduler/descheduler"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  livenessProbe: {
    httpGet: {
      // Default: `"/healthz"`
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      // Default: `10258`
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTPS"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `20`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapPorts(f): { ports: std.map(f, super.ports) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  podDisruptionBudget: {
    withAnnotations(annotations): { podDisruptionBudget+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { podDisruptionBudget+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // Default: `""`
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
    // Default: `1`
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
  },
  // Helpers to construct a single item of `ports`.
  ports: {
    // Default: `10258`
    withContainerPort(containerPort): { containerPort: containerPort },
    // Default: `"TCP"`
    withProtocol(protocol): { protocol: protocol },
  },
  rbac: {
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
  },
  resources: {
    limits: {
      // Default: `"500m"`
      withCpu(cpu): { resources+: { limits+: { cpu: cpu } } },
      // Default: `"256Mi"`
      withMemory(memory): { resources+: { limits+: { memory: memory } } },
    },
    requests: {
      // Default: `"500m"`
      withCpu(cpu): { resources+: { requests+: { cpu: cpu } } },
      // Default: `"256Mi"`
      withMemory(memory): { resources+: { requests+: { memory: memory } } },
    },
    withLimits(limits): { resources+: { limits: limits } },
    // **Note:** This function merges passed data with existing values
    withLimitsMixin(limits): { resources+: { limits+: limits } },
    withRequests(requests): { resources+: { requests: requests } },
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resources+: { requests+: requests } },
  },
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    // Default: `false`
    withPrivileged(privileged): { securityContext+: { privileged: privileged } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1000`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  service: {
    // Transforms each element using the function f.
    mapIpFamilies(f): { service+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Default: `false`
    withEnabled(enabled): { service+: { enabled: enabled } },
    // [array] List of IP families (e.g. IPv4, IPv6) assigned to the service.
    withIpFamilies(ipFamilies): { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // [array] List of IP families (e.g. IPv4, IPv6) assigned to the service.
    //
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // [string], support SingleStack, PreferDualStack and RequireDualStack
    //
    // Default: `""`
    withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipFamilyPolicy: ipFamilyPolicy } },
  },
  serviceAccount: {
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    // Transforms each element using the function f.
    mapMetricRelabelings(f): { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } },
    // Transforms each element using the function f.
    mapRelabelings(f): { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } },
    withAdditionalLabels(additionalLabels): { serviceMonitor+: { additionalLabels: additionalLabels } },
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { serviceMonitor+: { additionalLabels+: additionalLabels } },
    // Default: `"monitoring.coreos.com/v1"`
    withApiVersion(apiVersion): { serviceMonitor+: { apiVersion: apiVersion } },
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Default: `true`
    withInsecureSkipVerify(insecureSkipVerify): { serviceMonitor+: { insecureSkipVerify: insecureSkipVerify } },
    // Default: `""`
    withInterval(interval): { serviceMonitor+: { interval: interval } },
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // **Note:** This function appends passed data to existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // **Note:** This function appends passed data to existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    withServerName(serverName): { serviceMonitor+: { serverName: serverName } },
  },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withCmdOptions(cmdOptions): { cmdOptions: cmdOptions },
  // **Note:** This function merges passed data with existing values
  withCmdOptionsMixin(cmdOptions): { cmdOptions+: cmdOptions },
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withCronJobAnnotations(cronJobAnnotations): { cronJobAnnotations: cronJobAnnotations },
  // **Note:** This function merges passed data with existing values
  withCronJobAnnotationsMixin(cronJobAnnotations): { cronJobAnnotations+: cronJobAnnotations },
  // Default: `"batch/v1"`
  withCronJobApiVersion(cronJobApiVersion): { cronJobApiVersion: cronJobApiVersion },
  withCronJobLabels(cronJobLabels): { cronJobLabels: cronJobLabels },
  // **Note:** This function merges passed data with existing values
  withCronJobLabelsMixin(cronJobLabels): { cronJobLabels+: cronJobLabels },
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  withDeschedulerPolicy(deschedulerPolicy): { deschedulerPolicy: deschedulerPolicy },
  // Default: `"descheduler/v1alpha2"`
  withDeschedulerPolicyAPIVersion(deschedulerPolicyAPIVersion): { deschedulerPolicyAPIVersion: deschedulerPolicyAPIVersion },
  // **Note:** This function merges passed data with existing values
  withDeschedulerPolicyMixin(deschedulerPolicy): { deschedulerPolicy+: deschedulerPolicy },
  // Default: `"5m"`
  withDeschedulingInterval(deschedulingInterval): { deschedulingInterval: deschedulingInterval },
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: imagePullSecrets },
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  withJobAnnotations(jobAnnotations): { jobAnnotations: jobAnnotations },
  // **Note:** This function merges passed data with existing values
  withJobAnnotationsMixin(jobAnnotations): { jobAnnotations+: jobAnnotations },
  withJobLabels(jobLabels): { jobLabels: jobLabels },
  // **Note:** This function merges passed data with existing values
  withJobLabelsMixin(jobLabels): { jobLabels+: jobLabels },
  // Default: `"CronJob"`
  withKind(kind): { kind: kind },
  withLeaderElection(leaderElection): { leaderElection: leaderElection },
  // **Note:** This function merges passed data with existing values
  withLeaderElectionMixin(leaderElection): { leaderElection+: leaderElection },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Override the deployment namespace; defaults to .Release.Namespace
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withPorts(ports): { ports: if std.isArray(v=ports) then ports else [ports] },
  // **Note:** This function appends passed data to existing values
  withPortsMixin(ports): { ports+: if std.isArray(v=ports) then ports else [ports] },
  // Default: `"system-cluster-critical"`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // Default: `1`
  withReplicas(replicas): { replicas: replicas },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Default: `"*/2 * * * *"`
  withSchedule(schedule): { schedule: schedule },
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  // Default: `false`
  withSuspend(suspend): { suspend: suspend },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
}
